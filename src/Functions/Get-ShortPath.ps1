<#
    .LINK
        https://devblogs.microsoft.com/scripting/use-powershell-to-display-short-file-and-folder-names/
    .LINK
        https://learn.microsoft.com/windows/win32/api/fileapi/nf-fileapi-getshortpathnamew
#>

[CmdletBinding()]
param (
        [string]
    $Path = $PSCommandPath
)

function Get-ShortPath1 {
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

function Get-ShortPath2 {
    param ($Path)

    $getPathNameSignature = @'
        using System;
        using System.Runtime.InteropServices;
        using System.Text;

        namespace Win32 {
            public static class GetPath {
                [DllImport("kernel32.dll", CharSet = CharSet.Unicode, EntryPoint = "GetShortPathNameW", SetLastError=true)]
                public static extern int GetShortPathName(
                   string longPath,
                   StringBuilder shortPath,
                   int bufferSize);
            }
        }
'@
    Add-Type -TypeDefinition $getPathNameSignature

    $shortBuffer = [Text.StringBuilder]::new($Path.Length * 2)
    $null = [Win32.GetPath]::GetShortPathName($Path, $shortBuffer, $shortBuffer.Capacity)
    $shortBuffer.ToString()
}

Get-ShortPath1 -Path $Path
Get-ShortPath2 -Path $Path
