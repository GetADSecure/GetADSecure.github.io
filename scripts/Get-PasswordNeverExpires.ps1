<#
.SYNOPSIS
    Lists enabled Active Directory users whose passwords never expire.

.DESCRIPTION
    READ-ONLY. This script queries the directory and makes no changes.

    Accounts with non-expiring passwords are often old service accounts with
    weak or widely known passwords. Review each one and move it to a group
    managed service account (gMSA) or a rotated password where you can.

.PARAMETER SearchBase
    Distinguished name of the OU to search. Defaults to the whole domain.

.EXAMPLE
    .\Get-PasswordNeverExpires.ps1

.EXAMPLE
    .\Get-PasswordNeverExpires.ps1 -SearchBase 'OU=Service Accounts,DC=corp,DC=example,DC=com' |
        Export-Csv .\never-expires.csv -NoTypeInformation

.NOTES
    Requires the ActiveDirectory module (RSAT).
#>
[CmdletBinding()]
param(
    [string]$SearchBase
)

#Requires -Modules ActiveDirectory

$params = @{
    Filter     = 'PasswordNeverExpires -eq $true -and Enabled -eq $true'
    Properties = 'PasswordNeverExpires', 'PasswordLastSet', 'LastLogonTimestamp', 'ServicePrincipalName'
}
if ($SearchBase) { $params.SearchBase = $SearchBase }

Get-ADUser @params |
    Select-Object Name,
        SamAccountName,
        PasswordLastSet,
        @{ Name = 'LastLogon'; Expression = {
            if ($_.LastLogonTimestamp) { [DateTime]::FromFileTime($_.LastLogonTimestamp) }
        } },
        @{ Name = 'HasSPN'; Expression = { [bool]$_.ServicePrincipalName } },
        DistinguishedName |
    Sort-Object PasswordLastSet
