#requires -Version 7.0
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [string] $Report,
    [string[]] $Attachment = @(),
    [switch] $RepairPublicationDate,
    [switch] $Preview
)

$ErrorActionPreference = 'Stop'
& (Join-Path $PSScriptRoot 'Publish-Report.ps1') -Report $Report -Attachment $Attachment -ArchiveMainOnly -RepairPublicationDate:$RepairPublicationDate -Preview:$Preview
