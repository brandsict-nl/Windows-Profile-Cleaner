# Run as Administrator
$profiles = Get-ChildItem "C:\Users" -Directory | Where-Object { $_.Name -notin @("Public","Default") }

foreach ($profile in $profiles) {
    $cachePaths = @(
        "$($profile.FullName)\AppData\Local\Adobe\Acrobat\DC\Service Worker\CacheStorage",
        "$($profile.FullName)\AppData\LocalLow\Adobe\Acrobat\DC\Service Worker\CacheStorage",
		"$($profile.FullName)\AppData\LocalLow\Adobe\AcroCef\DC\Acrobat\Cache\Service Worker\CacheStorage",	
		"$($profile.FullName)\AppData\LocalLow\Adobe\AcroCef\DC\Acrobat\Cache\Cache\Cache_Data"	
    )
    foreach ($path in $cachePaths) {
        if (Test-Path $path) {
            Write-Output "Clearing Adobe Reader Service Worker cache at $path"
            Remove-Item -Path $path -Recurse -Force -ErrorAction SilentlyContinue
        }
    }
}
