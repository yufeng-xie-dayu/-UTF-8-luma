if ($global:CodexUtf8PowerShellProfileLoaded) { return }
$global:CodexUtf8PowerShellProfileLoaded = $true

# Force UTF-8 I/O for PowerShell sessions.
[Console]::InputEncoding = [System.Text.UTF8Encoding]::new($false)
[Console]::OutputEncoding = [System.Text.UTF8Encoding]::new($false)
$OutputEncoding = [System.Text.UTF8Encoding]::new($false)
chcp 65001 > $null

# Windows PowerShell 5.1 does not assume UTF-8 for BOM-less text files.
# Keep common file-reading/writing commands on UTF-8 so `cat`/`type`/`gc`
# do not silently decode UTF-8 files as the system ANSI code page.
$PSDefaultParameterValues['Get-Content:Encoding'] = 'UTF8'
$PSDefaultParameterValues['Set-Content:Encoding'] = 'UTF8'
$PSDefaultParameterValues['Add-Content:Encoding'] = 'UTF8'
$PSDefaultParameterValues['Out-File:Encoding'] = 'UTF8'
$PSDefaultParameterValues['Import-Csv:Encoding'] = 'UTF8'
$PSDefaultParameterValues['Export-Csv:Encoding'] = 'UTF8'
$PSDefaultParameterValues['Select-String:Encoding'] = 'UTF8'
