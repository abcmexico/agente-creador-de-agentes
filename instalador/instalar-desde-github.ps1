[CmdletBinding()]
param(
    [string]$RepositorioZipUrl = 'https://github.com/abcmexico/agente-creador-de-agentes/archive/refs/heads/main.zip',
    [switch]$EjecutarPruebas,
    [switch]$ConservarDescarga
)

$ErrorActionPreference = 'Stop'

function Escribir-Estado([string]$Mensaje) {
    Write-Host "[Agente creador] $Mensaje" -ForegroundColor Cyan
}

function Encontrar-O-CrearChatGPT {
    $Candidatos = @(
        (Join-Path $HOME 'OneDrive\Documentos\ChatGPT'),
        (Join-Path $HOME 'Documentos\ChatGPT'),
        (Join-Path $HOME 'OneDrive\Documents\ChatGPT'),
        (Join-Path $HOME 'Documents\ChatGPT')
    )

    foreach ($Candidato in $Candidatos) {
        if (Test-Path -LiteralPath $Candidato -PathType Container) {
            return (Resolve-Path -LiteralPath $Candidato).Path
        }
    }

    $Nuevo = Join-Path $HOME 'OneDrive\Documentos\ChatGPT'
    New-Item -ItemType Directory -Force -Path $Nuevo | Out-Null
    return (Resolve-Path -LiteralPath $Nuevo).Path
}

$CarpetaChatGPT = Encontrar-O-CrearChatGPT
$Destino = Join-Path $CarpetaChatGPT 'Creador de Agentes'
$TrabajoTemporal = Join-Path ([IO.Path]::GetTempPath()) ("agente-creador-" + [guid]::NewGuid().ToString('N'))
$Zip = Join-Path $TrabajoTemporal 'agente-creador-de-agentes-main.zip'
$Extraccion = Join-Path $TrabajoTemporal 'extraido'

try {
    New-Item -ItemType Directory -Force -Path $TrabajoTemporal, $Extraccion | Out-Null
    Escribir-Estado "Carpeta ChatGPT: $CarpetaChatGPT"
    Escribir-Estado "Creando destino: $Destino"
    New-Item -ItemType Directory -Force -Path $Destino | Out-Null

    Escribir-Estado 'Descargando el ZIP desde GitHub...'
    Invoke-WebRequest -Uri $RepositorioZipUrl -OutFile $Zip -UseBasicParsing

    Escribir-Estado 'Descomprimiendo el ZIP...'
    Expand-Archive -LiteralPath $Zip -DestinationPath $Extraccion -Force

    $RepositorioDescargado = Join-Path $Extraccion 'agente-creador-de-agentes-main'
    if (-not (Test-Path -LiteralPath (Join-Path $RepositorioDescargado 'instalador\instalar.ps1'))) {
        $Encontrado = Get-ChildItem -LiteralPath $Extraccion -Directory | Where-Object {
            Test-Path -LiteralPath (Join-Path $_.FullName 'instalador\instalar.ps1')
        } | Select-Object -First 1
        if ($null -eq $Encontrado) {
            throw 'El ZIP no contiene el instalador esperado.'
        }
        $RepositorioDescargado = $Encontrado.FullName
    }

    $Instalador = Join-Path $RepositorioDescargado 'instalador\instalar.ps1'
    Escribir-Estado 'Ejecutando la instalación del agente...'
    $Argumentos = @('-NoProfile', '-ExecutionPolicy', 'Bypass', '-File', $Instalador, '-Destino', $Destino, '-CrearEntornoVirtual')
    if ($EjecutarPruebas) { $Argumentos += '-EjecutarPruebas' }
    & powershell.exe @Argumentos
    if ($LASTEXITCODE -ne 0) { throw 'El instalador devolvió un error.' }

    Write-Host ''
    Write-Host 'Instalación desde GitHub completada.' -ForegroundColor Green
    Write-Host "Agente instalado en: $Destino"
}
finally {
    if (-not $ConservarDescarga -and (Test-Path -LiteralPath $TrabajoTemporal)) {
        Remove-Item -LiteralPath $TrabajoTemporal -Recurse -Force
    }
}

