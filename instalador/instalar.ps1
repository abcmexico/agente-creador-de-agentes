[CmdletBinding()]
param(
    [string]$Destino,
    [switch]$CrearEntornoVirtual,
    [switch]$EjecutarPruebas
)

$ErrorActionPreference = 'Stop'
$Repositorio = [IO.Path]::GetFullPath((Split-Path -Parent $PSScriptRoot)).TrimEnd('\')

function Escribir-Estado([string]$Mensaje) {
    Write-Host "[Agente creador] $Mensaje" -ForegroundColor Cyan
}

function Encontrar-CarpetaChatGPT {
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

    return $null
}

if ([string]::IsNullOrWhiteSpace($Destino)) {
    $CarpetaChatGPT = Encontrar-CarpetaChatGPT
    if ([string]::IsNullOrWhiteSpace($CarpetaChatGPT)) {
        throw "No encontré la carpeta 'ChatGPT'. Créala dentro de Documentos o indica el destino manualmente con -Destino."
    }
    $Destino = Join-Path $CarpetaChatGPT 'Creador de Agentes'
    Escribir-Estado "Carpeta ChatGPT encontrada: $CarpetaChatGPT"
}
$Destino = [IO.Path]::GetFullPath($Destino).TrimEnd('\')

Escribir-Estado "Verificando el repositorio..."
$ArchivosBase = @('AGENTS.md', 'README.md', 'agente-creador', 'docs', 'plantillas', 'src', 'tests')
foreach ($Elemento in $ArchivosBase) {
    if (-not (Test-Path -LiteralPath (Join-Path $Repositorio $Elemento))) {
        throw "No se encontró '$Elemento'. Ejecuta este instalador desde la raíz del repositorio."
    }
}

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    throw 'Python no está disponible en PATH. Instala Python 3.10 o posterior y vuelve a ejecutar el instalador.'
}

Escribir-Estado "Creando la carpeta de destino: $Destino"
New-Item -ItemType Directory -Force -Path $Destino | Out-Null

if ($Repositorio -eq $Destino) {
    Escribir-Estado 'El repositorio ya está dentro de la carpeta de destino; no se copiarán archivos sobre sí mismos.'
} else {
    foreach ($Elemento in $ArchivosBase) {
        $Origen = Join-Path $Repositorio $Elemento
        Escribir-Estado "Copiando $Elemento"
        Copy-Item -LiteralPath $Origen -Destination $Destino -Recurse -Force
    }

    foreach ($ArchivoOpcional in @('.gitignore', '.github')) {
        $Origen = Join-Path $Repositorio $ArchivoOpcional
        if (Test-Path -LiteralPath $Origen) {
            Copy-Item -LiteralPath $Origen -Destination $Destino -Recurse -Force
        }
    }
}

New-Item -ItemType Directory -Force -Path (Join-Path $Destino 'salidas') | Out-Null

$Python = 'python'

if ($CrearEntornoVirtual) {
    Escribir-Estado 'Creando entorno virtual...'
    & python -m venv (Join-Path $Destino '.venv')
    if ($LASTEXITCODE -ne 0) {
        Write-Warning 'No fue posible crear el entorno virtual. Se continuará usando el Python del sistema.'
    }
}

$PythonLocal = Join-Path $Destino '.venv\Scripts\python.exe'
if (Test-Path -LiteralPath $PythonLocal) {
    $Python = $PythonLocal
}

$Lanzador = @'
[CmdletBinding()]
param(
    [Parameter(ValueFromRemainingArguments = $true)]
    [string[]]$Argumentos
)

$Raiz = Split-Path -Parent $MyInvocation.MyCommand.Path
$PythonLocal = Join-Path $Raiz '.venv\Scripts\python.exe'
if (Test-Path -LiteralPath $PythonLocal) {
    $Python = $PythonLocal
} else {
    $Python = 'python'
}

& $Python (Join-Path $Raiz 'src\creador_agentes.py') @Argumentos
exit $LASTEXITCODE
'@
Set-Content -LiteralPath (Join-Path $Destino 'agente-creador.ps1') -Value $Lanzador -Encoding UTF8

Escribir-Estado 'Comprobando la instalación...'
& $Python -m py_compile (Join-Path $Destino 'src\creador_agentes.py')
if ($LASTEXITCODE -ne 0) { throw 'La comprobación de sintaxis de Python falló.' }

if ($EjecutarPruebas) {
    Escribir-Estado 'Ejecutando pruebas...'
    Push-Location -LiteralPath $Destino
    try {
        & $Python -m unittest discover -s '.\tests' -v
        if ($LASTEXITCODE -ne 0) { throw 'Las pruebas no pasaron.' }
    } finally {
        Pop-Location
    }
}

Write-Host ''
Write-Host 'Instalación completada.' -ForegroundColor Green
Write-Host "Carpeta: $Destino"
Write-Host "Lanzador: $(Join-Path $Destino 'agente-creador.ps1')"
Write-Host "Ejecuta: & '$(Join-Path $Destino 'agente-creador.ps1')'"

