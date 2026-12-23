<#
    .LINK
        https://devblogs.microsoft.com/scripting/use-powershell-to-display-short-file-and-folder-names/
#>

[CmdletBinding()]
param (
        [string]
    $Path = $PSCommandPath
)

function Get-ShortPath {
    [CmdletBinding()]
    param (
            [string]
        $Path
    )

    $item = Get-Item -LiteralPath $Path -ErrorAction Stop

    $fso = New-Object -ComObject Scripting.FileSystemObject
    if ($item.PSIsContainer) {
        $fso.GetFolder($item.FullName).ShortPath
    } else {
        $fso.GetFile($item.FullName).ShortPath
    }
}

Get-ShortPath -Path $Path
