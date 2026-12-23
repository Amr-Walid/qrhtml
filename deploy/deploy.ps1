# Publish the public files of this repo to the IIS root. Run on the server; safe to repeat.
# powershell -NoProfile -ExecutionPolicy Bypass -File E:\Projects\qrhtml\repo\deploy\deploy.ps1
param([string]$Root = 'E:\Projects\qrhtml')

$git = 'E:\Projects\_tools\mingit\cmd\git.exe'
$repo = Join-Path $Root 'repo'
$www = Join-Path $Root 'www'

& $git -C $repo pull --ff-only --quiet
if ($LASTEXITCODE) { throw "git pull failed" }

New-Item -ItemType Directory -Force $www -ErrorAction Stop | Out-Null
Copy-Item (Join-Path $repo 'index.html'), (Join-Path $repo 'deploy\web.config') $www -Force -ErrorAction Stop
robocopy (Join-Path $repo 'iqibla') (Join-Path $www 'iqibla') /MIR /NJH /NJS /NP /NDL /NFL | Out-Null
if ($LASTEXITCODE -ge 8) { throw "robocopy failed with $LASTEXITCODE" }

"published $(& $git -C $repo rev-parse --short HEAD) to $www"
exit 0
