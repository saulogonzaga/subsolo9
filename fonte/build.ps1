# Monta o cartucho: .\fonte\build.ps1
param([string]$Preview = '', [string]$Extra = '', [string]$Name = 'subsolo9', [string]$OutDir = '')
$ErrorActionPreference = 'Stop'
if (-not $OutDir) { $OutDir = Split-Path $PSScriptRoot }
Add-Type -Path (Join-Path $PSScriptRoot 'build.cs') -ReferencedAssemblies System.Drawing
$src = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'jogo.lua'))
$ex = ''
if ($Extra) { $ex = [IO.File]::ReadAllText($Extra) }
$capa = Join-Path $PSScriptRoot 'capa.png'
if (Test-Path $capa) { [Build]::CoverFile = $capa }
[Build]::Run($src, $OutDir, $Preview, $ex, $Name)
