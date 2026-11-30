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

function Obtener-PythonValido {
    $Candidatos = @()
    $PyLauncher = Get-Command py -ErrorAction SilentlyContinue
    if ($null -ne $PyLauncher) {
        $Candidatos += [PSCustomObject]@{ Ejecutable = $PyLauncher.Source; Prefijo = @('-3') }
    }
    $PythonCommand = Get-Command python -ErrorAction SilentlyContinue
    if ($null -ne $PythonCommand) {
        $Candidatos += [PSCustomObject]@{ Ejecutable = $PythonCommand.Source; Prefijo = @() }
    }

    foreach ($Candidato in $Candidatos) {
        $VersionCode = "import sys; print('{}.{}'.format(sys.version_info[0], sys.version_info[1]))"
        $VersionArgs = @($Candidato.Prefijo) + @('-c', $VersionCode)
        $VersionTexto = (& $Candidato.Ejecutable @VersionArgs 2>$null | Select-Object -First 1)
        if ($VersionTexto) {
            try {
                $Version = [version]$VersionTexto.Trim()
                if ($Version -ge [version]'3.10') {
                    return [PSCustomObject]@{
                        Ejecutable = $Candidato.Ejecutable
                        Prefijo = @($Candidato.Prefijo)
                        Version = $Version
                    }
                }
            } catch {
                continue
            }
        }
    }
    return $null
}

function Instalar-PythonSiHaceFalta {
    $PythonEncontrado = Obtener-PythonValido
    if ($null -ne $PythonEncontrado) {
        return $PythonEncontrado
    }

    $Winget = Get-Command winget -ErrorAction SilentlyContinue
    if ($null -eq $Winget) {
        throw 'No se encontró Python 3.10 o posterior ni winget. Instala Python desde https://www.python.org/downloads/ y vuelve a ejecutar el instalador.'
    }

    Escribir-Estado 'Python 3.10 o posterior no está disponible. Instalando Python 3.12 con winget...'
    & $Winget.Source install --id Python.Python.3.12 -e --scope user --accept-source-agreements --accept-package-agreements
    if ($LASTEXITCODE -ne 0) {
        throw 'winget no pudo instalar Python. Instálalo desde https://www.python.org/downloads/ y vuelve a ejecutar el instalador.'
    }

    $env:Path = [Environment]::GetEnvironmentVariable('Path', 'Machine') + ';' + [Environment]::GetEnvironmentVariable('Path', 'User')
    $PythonEncontrado = Obtener-PythonValido
    if ($null -eq $PythonEncontrado) {
        throw 'Python se instaló, pero esta ventana no lo encuentra todavía. Cierra PowerShell, ábrelo de nuevo y repite el instalador.'
    }
    return $PythonEncontrado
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
$ArchivosBase = @('AGENTS.md', 'README.md', 'requirements.txt', 'agente-creador', 'docs', 'plantillas', 'src', 'tests')
foreach ($Elemento in $ArchivosBase) {
    if (-not (Test-Path -LiteralPath (Join-Path $Repositorio $Elemento))) {
        throw "No se encontró '$Elemento'. Ejecuta este instalador desde la raíz del repositorio."
    }
}

if (-not (Get-Command python -ErrorAction SilentlyContinue)) {
    Escribir-Estado 'Python no está en PATH; se intentará instalar automáticamente.'
}

$PythonBase = Instalar-PythonSiHaceFalta
Escribir-Estado "Python $($PythonBase.Version) disponible."

Escribir-Estado "Creando la carpeta de destino: $Destino"
New-Item -ItemType Directory -Force -Path $Destino | Out-Null

function Copiar-ElementoSeguro([string]$Elemento) {
    $Origen = Join-Path $Repositorio $Elemento
    $DestinoElemento = Join-Path $Destino $Elemento
    if ((Test-Path -LiteralPath $Origen -PathType Leaf) -and (Test-Path -LiteralPath $DestinoElemento -PathType Leaf)) {
        try {
            $DestinoItem = Get-Item -LiteralPath $DestinoElemento
            if (($DestinoItem.Attributes -band [IO.FileAttributes]::ReadOnly) -ne 0) {
                $DestinoItem.IsReadOnly = $false
            }
            $HashOrigen = (Get-FileHash -LiteralPath $Origen -Algorithm SHA256).Hash
            $HashDestino = (Get-FileHash -LiteralPath $DestinoElemento -Algorithm SHA256).Hash
            if ($HashOrigen -eq $HashDestino) {
                Escribir-Estado "$Elemento ya está actualizado."
                return
            }
        } catch {
            # Se intentará copiar; el manejo específico ocurre si Windows lo bloquea.
        }
    }

    try {
        if (Test-Path -LiteralPath $Origen -PathType Leaf) {
            Copy-Item -LiteralPath $Origen -Destination $DestinoElemento -Force
        } else {
            Copy-Item -LiteralPath $Origen -Destination $Destino -Recurse -Force
        }
    } catch {
        if ($Elemento -eq 'requirements.txt' -and (Test-Path -LiteralPath $DestinoElemento -PathType Leaf)) {
            Write-Warning 'requirements.txt está bloqueado por Windows o OneDrive. Se conservará el archivo existente y continuará la instalación.'
            return
        }
        throw
    }
}

if ($Repositorio -eq $Destino) {
    Escribir-Estado 'El repositorio ya está dentro de la carpeta de destino; no se copiarán archivos sobre sí mismos.'
} else {
    foreach ($Elemento in $ArchivosBase) {
        Escribir-Estado "Copiando $Elemento"
        Copiar-ElementoSeguro $Elemento
    }

    foreach ($ArchivoOpcional in @('.gitignore', '.github')) {
        $Origen = Join-Path $Repositorio $ArchivoOpcional
        if (Test-Path -LiteralPath $Origen) {
            Copy-Item -LiteralPath $Origen -Destination $Destino -Recurse -Force
        }
    }
}

New-Item -ItemType Directory -Force -Path (Join-Path $Destino 'salidas') | Out-Null

$Python = $PythonBase.Ejecutable
$PythonPrefijo = @($PythonBase.Prefijo)

if ($CrearEntornoVirtual) {
    Escribir-Estado 'Creando entorno virtual...'
    $VenvArgs = @($PythonPrefijo) + @('-m', 'venv', (Join-Path $Destino '.venv'))
    & $Python @VenvArgs
    if ($LASTEXITCODE -ne 0) {
        Write-Warning 'No fue posible crear el entorno virtual. Se continuará usando el Python del sistema.'
    }
}

$PythonLocal = Join-Path $Destino '.venv\Scripts\python.exe'
if (Test-Path -LiteralPath $PythonLocal) {
    $Python = $PythonLocal
    $PythonPrefijo = @()
}

$Requirements = Join-Path $Destino 'requirements.txt'
$Dependencias = @()
if (Test-Path -LiteralPath $Requirements) {
    $Dependencias = Get-Content -LiteralPath $Requirements -Encoding UTF8 | Where-Object {
        $Linea = $_.Trim()
        if ($Linea -and -not $Linea.StartsWith('#')) { $true } else { $false }
    }
}
if ($Dependencias.Count -gt 0) {
    Escribir-Estado 'Instalando dependencias declaradas en requirements.txt...'
    $PipArgs = @($PythonPrefijo) + @('-m', 'pip', 'install', '-r', $Requirements)
    & $Python @PipArgs
    if ($LASTEXITCODE -ne 0) { throw 'No fue posible instalar las dependencias de Python.' }
} else {
    Escribir-Estado 'No hay dependencias externas declaradas; se utilizará la biblioteca estándar de Python.'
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
$CompileArgs = @($PythonPrefijo) + @('-m', 'py_compile', (Join-Path $Destino 'src\creador_agentes.py'))
& $Python @CompileArgs
if ($LASTEXITCODE -ne 0) { throw 'La comprobación de sintaxis de Python falló.' }

if ($EjecutarPruebas) {
    Escribir-Estado 'Ejecutando pruebas...'
    Push-Location -LiteralPath $Destino
    try {
        $TestArgs = @($PythonPrefijo) + @('-m', 'unittest', 'discover', '-s', '.\tests', '-v')
        & $Python @TestArgs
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

