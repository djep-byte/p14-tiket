$ErrorActionPreference='Stop'
Set-Location $PSScriptRoot
if (!(Test-Path site/spark)) { composer create-project codeigniter4/appstarter site; if ($LASTEXITCODE) { throw 'Composer failed' } }
Copy-Item app/* site/app -Recurse -Force
Copy-Item public/* site/public -Recurse -Force
Copy-Item Routes.php site/app/Config/Routes.php -Force
if (!(Test-Path site/.env)) { Copy-Item .env.example site/.env }
Set-Location site
composer require dompdf/dompdf endroid/qr-code:^5.0
if ($LASTEXITCODE) { throw 'Dependency installation failed' }
