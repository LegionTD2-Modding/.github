# Installs ProLeak's latest release into Legion TD 2 (Windows). get.proleak.org serves this script
# at /install.ps1:
#
#   powershell -c "irm https://get.proleak.org/install.ps1 | iex"
#
# It runs install.ps1 from ProLeak's latest GitHub release with the same arguments. That script
# checks every download against its SHA-256 sum.
$ErrorActionPreference = "Stop"
# Windows PowerShell 5.1 does not offer TLS 1.2 by default, and GitHub requires it.
[Net.ServicePointManager]::SecurityProtocol = [Net.ServicePointManager]::SecurityProtocol -bor [Net.SecurityProtocolType]::Tls12

$url = "https://github.com/LegionTD2-Modding/ProLeak/releases/latest/download/install.ps1"
$file = Join-Path ([IO.Path]::GetTempPath()) ("proleak-install-" + [guid]::NewGuid() + ".ps1")
try {
    Invoke-WebRequest -UseBasicParsing -Uri $url -OutFile $file
    $script = [IO.File]::ReadAllText($file)
} finally {
    Remove-Item -LiteralPath $file -Force -ErrorAction SilentlyContinue
}
& ([scriptblock]::Create($script)) @args
