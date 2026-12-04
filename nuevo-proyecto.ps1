<#
.SYNOPSIS
  Crea un juego nuevo de Gramonia a partir de plantilla/.
.DESCRIPTION
  Crea un juego nuevo de Gramonia en <Ruta>/<Nombre>, a partir de la
  plantilla del canon (devcontainer, .gitignore, CLAUDE.md).
.PARAMETER Nombre
  Minúsculas, números y guiones. Empieza con letra. Ejemplo: colores-de-gramonia
.PARAMETER Ruta
  Carpeta donde se crea <Ruta>/<Nombre>.
.PARAMETER Os
  Sistema de la compu donde vas a programar: linux o windows. El
  devcontainer siempre es Linux; esto solo cambia cosas de afuera del
  contenedor (finales de línea, symlinks).
.PARAMETER Org
  Opcional. Dominio para el applicationId de Android (ejemplo: ar.knopoff).
  Si no lo pasás, se pregunta en la terminal. El applicationId no se puede
  cambiar después de publicar la app.
.EXAMPLE
  .\nuevo-proyecto.ps1 -Nombre colores-de-gramonia -Ruta C:\Informatica\apps -Os windows
.EXAMPLE
  .\nuevo-proyecto.ps1 -Nombre colores-de-gramonia -Ruta /home/ivo/apps -Os linux -Org ar.knopoff
#>
[CmdletBinding()]
param(
  [Parameter(Position = 0)]
  [string]$Nombre,

  [Parameter(Position = 1)]
  [string]$Ruta,

  [Parameter(Position = 2)]
  [string]$Os,

  [Parameter(Position = 3)]
  [string]$Org
)

$ErrorActionPreference = "Stop"

function Set-FileNoBom([string]$Path, [string]$Content) {
  $utf8NoBom = New-Object System.Text.UTF8Encoding($false)
  [System.IO.File]::WriteAllText($Path, $Content, $utf8NoBom)
}

function Invoke-Native([string]$Exe, [string[]]$Args) {
  & $Exe @Args
  if ($LASTEXITCODE -ne 0) {
    throw "$Exe $($Args -join ' ') terminó con código $LASTEXITCODE"
  }
}

if (-not $Nombre -or -not $Ruta -or -not $Os) {
  Get-Help $PSCommandPath -Detailed
  exit 1
}

if ($Nombre -notmatch '^[a-z][a-z0-9-]*$') {
  Write-Error "El nombre '$Nombre' no es válido. Tiene que ser minúsculas, números y guiones, y empezar con una letra (ejemplo: colores-de-gramonia)."
  exit 1
}

if ($Os -ne "linux" -and $Os -ne "windows") {
  Write-Error "El sistema operativo tiene que ser 'linux' o 'windows', no '$Os'."
  exit 1
}

if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
  Write-Error "Necesitás tener git instalado."
  exit 1
}

$CanonDir = Split-Path -Parent $PSCommandPath
$PlantillaDir = Join-Path $CanonDir "plantilla"
$Dest = Join-Path $Ruta $Nombre

if ((Test-Path $Dest) -and (Get-ChildItem -Force $Dest -ErrorAction SilentlyContinue)) {
  Write-Error "'$Dest' ya existe y no está vacía."
  exit 1
}

if (-not $Org) {
  $Org = Read-Host "Org para el applicationId de Android [ar.knopoff]"
  if (-not $Org) { $Org = "ar.knopoff" }
}

$NombreDart = $Nombre -replace '-', '_'

Write-Host "Creando $Dest ..."
New-Item -ItemType Directory -Force -Path $Dest | Out-Null

# Copy-Item con "*" no trae ocultos: se enumeran con -Force y se copian
# de a uno (-Recurse trae el contenido completo de cada carpeta).
Get-ChildItem -Path $PlantillaDir -Force | ForEach-Object {
  Copy-Item -Path $_.FullName -Destination $Dest -Recurse -Force
}
Remove-Item (Join-Path $Dest "LEEME.md") -Force -ErrorAction SilentlyContinue

if ($Os -eq "windows") {
  # Si el canon se clonó con autocrlf, estos archivos vienen con CRLF y
  # post-create.sh falla dentro del contenedor Linux ("set: pipefail\r").
  Get-ChildItem -Path $Dest -Recurse -File | Where-Object {
    $_.Extension -in @(".sh", ".json", ".md") -or $_.Name -eq "Dockerfile"
  } | ForEach-Object {
    $texto = (Get-Content -Raw $_.FullName) -replace "`r`n", "`n" -replace "`r", "`n"
    Set-FileNoBom $_.FullName $texto
  }
}

$ClaudeMd = Join-Path $Dest "CLAUDE.md"
$claudeTexto = (Get-Content -Raw $ClaudeMd) -replace "NOMBRE DEL JUEGO", $Nombre
Set-FileNoBom $ClaudeMd $claudeTexto

$ProyectoEnv = Join-Path $Dest ".devcontainer/proyecto.env"
Set-FileNoBom $ProyectoEnv "NOMBRE=$Nombre`nNOMBRE_DART=$NombreDart`nORG=$Org`n"

$DocsDir = Join-Path $Dest "docs"
New-Item -ItemType Directory -Force -Path $DocsDir | Out-Null
Set-FileNoBom (Join-Path $DocsDir "diseno.md") "# Diseño de $Nombre`n`n(completar)`n"
Set-FileNoBom (Join-Path $DocsDir "codigo.md") "# Código de $Nombre`n`n## Versiones de la partida`n`n(completar: cada versión de GameSave y cómo se convierte la anterior)`n"

$CanonUrl = (git -C $CanonDir remote get-url origin 2>$null)
if (-not $CanonUrl) {
  $CanonUrl = "https://github.com/Ivanknop/gramonia-canon"
}
$CanonUrl = $CanonUrl -replace '\.git$', ''
if ($CanonUrl -match '^git@github\.com:(.+)$') {
  $CanonUrl = "https://github.com/$($Matches[1])"
}

Push-Location $Dest
try {
  Invoke-Native git @('init', '-b', 'main')
  if ($Os -eq "windows") {
    Invoke-Native git @('config', 'core.autocrlf', 'false')
  }
  Invoke-Native git @('submodule', 'add', $CanonUrl, 'canon')
} finally {
  Pop-Location
}

if ($Os -eq "windows") {
  $VscodeDir = Join-Path $Dest ".vscode"
  New-Item -ItemType Directory -Force -Path $VscodeDir | Out-Null
  Set-FileNoBom (Join-Path $VscodeDir "settings.json") "{`n  `"files.eol`": `"\n`"`n}`n"
}

$GitName = (git -C $Dest config user.name 2>$null)
$GitEmail = (git -C $Dest config user.email 2>$null)
$Commiteado = $false
if ($GitName -and $GitEmail) {
  Push-Location $Dest
  try {
    Invoke-Native git @('add', '-A')
    Invoke-Native git @('commit', '-q', '-m', 'Juego nuevo desde gramonia-canon')
    $Commiteado = $true
  } finally {
    Pop-Location
  }
}

Write-Host ""
Write-Host "Listo: $Dest"
Write-Host ""
Write-Host "OJO: el applicationId de Android ($Org.$NombreDart) no se puede cambiar después de publicar la app."
Write-Host ""
Write-Host "docs/ es local: docs/diseno.md queda solo en esta compu (hacele copia)."
Write-Host "A git van solo docs/codigo.md, docs/release-*.md y docs/glosario-*.md."

if (-not $Commiteado) {
  Write-Host ""
  Write-Host "Git no tiene user.name / user.email configurados: los archivos quedaron sin commitear."
  Write-Host "Configuralo (git config --global user.name / user.email) y commiteá a mano."
}

Write-Host ""
Write-Host "Próximos pasos:"
if ($Os -eq "linux") {
  Write-Host "- Instalá Docker si no lo tenés, y agregá tu usuario al grupo docker"
  Write-Host '  (sudo usermod -aG docker $USER; después cerrá sesión y volvé a entrar).'
  Write-Host '- Instalá la extensión "Dev Containers" en VS Code.'
  Write-Host "- Abrí $Dest en VS Code y elegí ""Reopen in Container"" (F1 -> Dev Containers: Reopen in Container)."
} else {
  Write-Host '- Instalá Docker Desktop con el backend de WSL 2, y la extensión "Dev Containers" en VS Code.'
  Write-Host '- Te conviene crear el proyecto dentro del sistema de archivos de WSL, no en una carpeta de Windows'
  Write-Host '  (tipo C:\...): ahí el contenedor anda mucho más lento.'
  if ($Ruta -match '^[A-Za-z]:[\\/]') {
    Write-Host "- La ruta que pasaste ($Ruta) es de Windows: considerá crear el proyecto dentro de WSL en cambio."
  }
  Write-Host "- Abrí la carpeta en VS Code y elegí ""Reopen in Container"" (F1 -> Dev Containers: Reopen in Container)."
  Write-Host '- El celular por depuración inalámbrica (adb connect) funciona igual desde el contenedor.'
}
