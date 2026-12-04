#requires -Version 7.0
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string] $Report,
    [string[]] $Attachment = @(),
    [switch] $Preview
)

$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'Publish-Report.ps1') -Report $Report -Attachment $Attachment -ArchiveMainOnly -Preview:$Preview
