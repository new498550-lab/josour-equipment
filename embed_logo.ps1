$b64 = [Convert]::ToBase64String([System.IO.File]::ReadAllBytes('logo.png'))
$html = [System.IO.File]::ReadAllText('index.html', [System.Text.Encoding]::UTF8)
$newHtml = $html.Replace('src="logo.png"', 'src="data:image/png;base64,' + $b64 + '"')
[System.IO.File]::WriteAllText('index.html', $newHtml, [System.Text.Encoding]::UTF8)
Write-Output "Successfully embedded logo into index.html!"
