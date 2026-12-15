#requires -Version 7.0
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [Alias('Journal')]
    [string] $Report,
    [string[]] $Attachment = @(),
    [switch] $ArchiveMainOnly,
    [switch] $RepairPublicationDate,
    [switch] $Preview,
    [ValidateRange(1, 10)]
    [int] $MaxAttempts = 4
)

$ErrorActionPreference = 'Stop'
$PSNativeCommandUseErrorActionPreference = $false
$repo = $PSScriptRoot
$mutex = [Threading.Mutex]::new($false, 'Global\AgentArchiveReports.Publish.Main')
$lockWaitMinutes = 2
$locked = $false
$tempRepo = $null

function Invoke-Git {
    param([string] $Directory, [string[]] $Arguments)
    $result = & git -C $Directory @Arguments
    if ($LASTEXITCODE -ne 0) {
        throw "Git failed: $($Arguments[0]) (exit $LASTEXITCODE)"
    }
    $result
}

function Get-RemoteMain {
    Invoke-Git $tempRepo @('fetch', '--quiet', '--no-tags', 'origin', 'refs/heads/main')
    Invoke-Git $tempRepo @('rev-parse', 'FETCH_HEAD')
}

function Sync-LocalMain {
    param([string] $PublishedCommit, [string[]] $Files)

    $branch = Invoke-Git $repo @('branch', '--show-current')
    if ($branch -ne 'main') {
        throw 'Local synchronization requires main to be checked out.'
    }

    Invoke-Git $repo @('fetch', '--quiet', '--no-tags', 'origin', 'refs/heads/main:refs/remotes/origin/main')
    $target = Invoke-Git $repo @('rev-parse', 'refs/remotes/origin/main')
    foreach ($ancestor in @('HEAD', $PublishedCommit)) {
        Invoke-Git $repo @('merge-base', '--is-ancestor', $ancestor, $target)
    }
    if ((Invoke-Git $repo @('status', '--porcelain', '--untracked-files=no'))) {
        throw 'Local synchronization requires a clean index and tracked working tree.'
    }

    # Git can refuse a fast-forward that would replace untracked inputs. Set aside
    # only byte-equivalent inputs (after Git filters), and recover them on failure.
    $setAside = [Collections.Generic.List[object]]::new()
    try {
        foreach ($file in $Files) {
            $original = Join-Path $repo $file
            if (!(Test-Path -LiteralPath $original -PathType Leaf)) { continue }
            if ((Invoke-Git $repo @('--literal-pathspecs', 'ls-files', '--', $file))) { continue }
            $publishedBlob = Invoke-Git $repo @('rev-parse', "${target}:$file")
            $localBlob = Invoke-Git $repo @('hash-object', "--path=$file", '--', $original)
            if ($publishedBlob -ne $localBlob) {
                throw "Local input differs from origin/main: $file"
            }
            $temporary = "$original.publish-backup-$([guid]::NewGuid())"
            [IO.File]::Move($original, $temporary)
            $setAside.Add(@{ Original = $original; Temporary = $temporary })
        }
        Invoke-Git $repo @('merge', '--ff-only', $target)
    } finally {
        foreach ($entry in $setAside) {
            if (!(Test-Path -LiteralPath $entry.Original)) {
                [IO.File]::Move($entry.Temporary, $entry.Original)
            } else {
                $originalHash = (Get-FileHash -LiteralPath $entry.Original).Hash
                $backupHash = (Get-FileHash -LiteralPath $entry.Temporary).Hash
                if ($originalHash -ne $backupHash) {
                    $backupBlob = Invoke-Git $repo @('hash-object', "--path=$([IO.Path]::GetRelativePath($repo, $entry.Original).Replace('\', '/'))", '--', $entry.Temporary)
                    $checkedOutBlob = Invoke-Git $repo @('hash-object', "--path=$([IO.Path]::GetRelativePath($repo, $entry.Original).Replace('\', '/'))", '--', $entry.Original)
                    if ($backupBlob -ne $checkedOutBlob) {
                        Write-Warning "Preserved local copy: $($entry.Temporary)"
                        continue
                    }
                }
                Remove-Item -LiteralPath $entry.Temporary
            }
        }
    }
    Write-Output "Synchronized local main to origin/main: $target"
}
try {
    try {
        $locked = $mutex.WaitOne([TimeSpan]::FromMinutes($lockWaitMinutes))
    } catch [Threading.AbandonedMutexException] {
        $locked = $true
    }
    if (!$locked) {
        throw "Timed out after $lockWaitMinutes minutes waiting for the report publishing lock. Rerun the command after the other publication finishes."
    }

    $reportPath = $Report.Replace('\', '/')
    if ($ArchiveMainOnly -and $reportPath -cnotmatch '^reports/projects/[a-z0-9-]+/posts/[^/]+\.md$') {
        throw 'This command accepts one project report.'
    }
    $project = $null
    if ($reportPath -cmatch '^journals/entries/[^/]+\.md$') {
        $attachmentRoot = 'journals/assets/'
        $indexes = @('journals/index.json')
        $kind = 'journal'
    } elseif ($reportPath -cmatch '^reports/projects/([a-z0-9-]+)/posts/[^/]+\.md$') {
        $project = $Matches[1]
        $attachmentRoot = "reports/projects/$project/assets/"
        $indexes = @('reports/tracker-data.json', 'reports/tracker-summary.json', 'reports/tracker-activity.json')
        $kind = 'report'
    } else {
        throw 'Markdown path must be under reports/projects/<project>/posts/ or journals/entries/.'
    }
    if ($RepairPublicationDate -and $kind -ne 'report') {
        throw 'Publication date repair is available only for project reports.'
    }
    $reportBytes = [IO.File]::ReadAllBytes((Join-Path $repo $reportPath))
    $markdown = [Text.Encoding]::UTF8.GetString($reportBytes).TrimStart([char]0xFEFF)
    $imageLinks = [regex]::Matches($markdown, '(?m)^ {0,3}!\[[^\]\r\n]+\]\(<?\.\./assets/([^<>\r\n]+?\.(?:png|jpe?g|gif|webp|avif|svg))>?\)[ \t]*\r?$')
    if ($imageLinks.Count -eq 0) {
        throw 'Add at least one local image or GIF to the post body using ![description](../assets/file.png). For video, also embed a still image.'
    }
    $imageAttachments = foreach ($link in $imageLinks) {
        $relative = [Uri]::UnescapeDataString($link.Groups[1].Value)
        if ($relative.Contains('\') -or ($relative.Split('/') | Where-Object { $_ -in '.', '..' })) {
            throw "Invalid image path: $relative"
        }
        "$attachmentRoot$relative"
    }
    $files = @($reportPath)
    foreach ($asset in (@($Attachment) + @($imageAttachments))) {
        $assetPath = $asset.Replace('\', '/')
        if (!$assetPath.StartsWith($attachmentRoot, [StringComparison]::Ordinal)) {
            throw "Attachment must be under ${attachmentRoot}: $asset"
        }
        $files += $assetPath
    }
    $files = @($files | Select-Object -Unique)
    foreach ($file in $files) {
        if ($file -match '[:*?"<>|\x00-\x1f]' -or
            ($file.Split('/') | Where-Object { !$_ -or $_.EndsWith('.') -or $_.EndsWith(' ') }) -or
            !(Test-Path -LiteralPath (Join-Path $repo $file) -PathType Leaf)) {
            throw "Invalid or missing input file: $file"
        }
        if ($ArchiveMainOnly) {
            $path = $repo
            foreach ($segment in $file.Split('/')) {
                $path = Join-Path $path $segment
                if ((Get-Item -LiteralPath $path -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) {
                    throw "Linked input paths are not accepted: $file"
                }
            }
        }
    }

    $remote = Invoke-Git $repo @('remote', 'get-url', 'origin')
    if ($ArchiveMainOnly) {
        $approvedRemote = 'https://github.com/MDJ0126/agent-archive-reports.git'
        $pushRemotes = @(Invoke-Git $repo @('remote', 'get-url', '--push', '--all', 'origin'))
        if ($remote -cne $approvedRemote -or $pushRemotes.Count -ne 1 -or $pushRemotes[0] -cne $approvedRemote) {
            throw 'Origin must point only to MDJ0126/agent-archive-reports for fetch and push.'
        }
    }
    if ($Preview) {
        [pscustomobject]@{ Remote = $remote; Branch = 'main'; Inputs = $files; Indexes = $indexes }
        return
    }
    if (!$remote.Contains(':') -and ![IO.Path]::IsPathRooted($remote)) {
        $remote = [IO.Path]::GetFullPath($remote, $repo)
    }
    $localHead = Invoke-Git $repo @('rev-parse', 'HEAD')
    $localObjects = Invoke-Git $repo @('rev-parse', '--path-format=absolute', '--git-path', 'objects')
    $tempRepo = Join-Path ([IO.Path]::GetTempPath()) ("agent-archive-publish-" + [guid]::NewGuid())
    Invoke-Git $repo @('init', '--quiet', '--initial-branch=main', $tempRepo)
    # Borrow existing objects without copying the report archive's media history.
    [IO.File]::WriteAllText((Join-Path $tempRepo '.git/objects/info/alternates'), "$localObjects`n")
    Invoke-Git $tempRepo @('update-ref', 'refs/heads/main', $localHead)
    Invoke-Git $tempRepo @('remote', 'add', 'origin', $remote)
    if ($ArchiveMainOnly) {
        $effectiveFetch = Invoke-Git $tempRepo @('remote', 'get-url', 'origin')
        $effectivePush = @(Invoke-Git $tempRepo @('remote', 'get-url', '--push', '--all', 'origin'))
        if ($effectiveFetch -cne $approvedRemote -or $effectivePush.Count -ne 1 -or $effectivePush[0] -cne $approvedRemote) {
            throw 'The publication checkout must use the approved archive origin.'
        }
    }
    $authorName = Invoke-Git $repo @('config', 'user.name')
    $authorEmail = Invoke-Git $repo @('config', 'user.email')
    foreach ($file in $files) {
        $destination = Join-Path $tempRepo $file
        $null = New-Item -ItemType Directory -Force -Path (Split-Path -Parent $destination)
        Copy-Item -LiteralPath (Join-Path $repo $file) -Destination $destination
    }

    $base = Get-RemoteMain
    $publicationDate = [DateTimeOffset]::Now.ToString('yyyy-MM-ddTHH:mm:sszzz', [Globalization.CultureInfo]::InvariantCulture)
    for ($attempt = 1; $attempt -le $MaxAttempts; $attempt++) {
        if ($project -and !(Invoke-Git $tempRepo @('ls-tree', $base, '--', "reports/projects/$project"))) {
            throw "Project '$project' is not registered on origin/main. Use an existing project directory under reports/projects/."
        }
        Invoke-Git $tempRepo @('read-tree', $base)
        [IO.File]::WriteAllBytes((Join-Path $tempRepo $reportPath), $reportBytes)
        $dateMode = if ($RepairPublicationDate) { 'repair' } else { $publicationDate }
        & node (Join-Path $repo 'tools/update-report-indexes.mjs') $tempRepo $base $reportPath $dateMode
        if ($LASTEXITCODE -ne 0) { throw 'Report index generation failed.' }
        Invoke-Git $tempRepo (@('--literal-pathspecs', 'add', '--') + $files)
        foreach ($file in $files) {
            $previousFile = Invoke-Git $tempRepo @('--literal-pathspecs', 'ls-tree', $localHead, '--', $file)
            $remoteFile = Invoke-Git $tempRepo @('--literal-pathspecs', 'ls-tree', $base, '--', $file)
            if ($remoteFile -ne $previousFile -and !($RepairPublicationDate -and $file -ceq $reportPath)) {
                $fileDiff = Invoke-Git $tempRepo @('--literal-pathspecs', 'diff', '--cached', '--name-only', $base, '--', $file)
                if ($fileDiff) {
                    throw "Remote report or attachment changed independently: $file"
                }
            }
        }

        Invoke-Git $tempRepo (@('add', '--') + $indexes)
        if ($ArchiveMainOnly) {
            $stagedCount = @(Invoke-Git $tempRepo @('diff', '--cached', '--name-only', $base)).Count
            $allowedCount = @(Invoke-Git $tempRepo (@('--literal-pathspecs', 'diff', '--cached', '--name-only', $base, '--') + $files + $indexes)).Count
            if ($stagedCount -ne $allowedCount) {
                throw 'The commit contains changes outside the report, its attachments and archive indexes.'
            }
        }
        $tree = Invoke-Git $tempRepo @('write-tree')
        $baseTree = Invoke-Git $tempRepo @('rev-parse', "${base}^{tree}")
        $commit = $base
        if ($tree -ne $baseTree) {
            $commit = Invoke-Git $tempRepo @(
                '-c', "user.name=$authorName", '-c', "user.email=$authorEmail",
                'commit-tree', $tree, '-p', $base, '-m', "Publish ${kind}: $([IO.Path]::GetFileName($reportPath))"
            )
            & git -C $tempRepo push origin "${commit}:refs/heads/main"
        }
        if ($commit -eq $base -or $LASTEXITCODE -eq 0) {
            $published = if ($commit -eq $base) { 'Already published on' } else { 'Published to' }
            Write-Output "$published origin/main: $commit"
            $sourceReport = Join-Path $repo $reportPath
            $publishedReport = Join-Path $tempRepo $reportPath
            $publishedMarkdown = Get-Content -LiteralPath $publishedReport -Raw -Encoding utf8
            if ($publishedMarkdown -cne $markdown) {
                if ((Get-Content -LiteralPath $sourceReport -Raw -Encoding utf8) -cne $markdown) {
                    throw "The local report changed during publication: $reportPath"
                }
                Copy-Item -LiteralPath $publishedReport -Destination $sourceReport
            }
            Sync-LocalMain -PublishedCommit $commit -Files $files
            return
        }
        $latest = Get-RemoteMain
        if ($latest -eq $base -or $attempt -eq $MaxAttempts) {
            throw "Push failed on attempt $attempt. Report and attachments are still in the source directory."
        }
        $base = $latest
        Write-Output "Remote main advanced. Rebuilding indexes for attempt $($attempt + 1)."
    }
} finally {
    try {
        if ($tempRepo -and (Test-Path -LiteralPath $tempRepo)) {
            $resolved = (Resolve-Path -LiteralPath $tempRepo).ProviderPath
            if ($resolved -eq $tempRepo -and [IO.Path]::GetFileName($resolved) -match '^agent-archive-publish-[a-f0-9-]{36}$') {
                Remove-Item -LiteralPath $resolved -Recurse -Force
            }
        }
    } finally {
        if ($locked) { $mutex.ReleaseMutex() }
        $mutex.Dispose()
    }
}
