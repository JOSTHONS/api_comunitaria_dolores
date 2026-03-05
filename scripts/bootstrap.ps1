Write-Host "Configurando API Comunitaria Dolores Hidalgo" -ForegroundColor Cyan

# Verificar si Python esta instalado
if (-Not (Get-Command "python" -ErrorAction SilentlyContinue)) {
    Write-Host "Error: Python no esta instalado o no esta en el PATH de Windows." -ForegroundColor Red
    exit 1
}

# Crear entorno virtual
Write-Host "Creando entorno virtual..." -ForegroundColor Cyan
python -m venv venv

# Actualizar pip e instalar dependencias usando el python del entorno virtual
Write-Host "Instalando dependencias de desarrollo..." -ForegroundColor Cyan
& ".\venv\Scripts\python.exe" -m pip install --upgrade pip setuptools wheel | Out-Null
& ".\venv\Scripts\pip.exe" install -r requirements/dev.txt

# Crear archivo .env si no existe
if (-Not (Test-Path ".env")) {
    Write-Host "Creando archivo .env" -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
}

# Crear directorio de logs
if (-Not (Test-Path "logs")) {
    New-Item -ItemType Directory -Force -Path "logs" | Out-Null
}

# Configurar pre-commit
Write-Host "Configurando pre-commit hooks..." -ForegroundColor Cyan
& ".\venv\Scripts\pre-commit.exe" install

Write-Host ""
Write-Host "Configuracion completada exitosamente!" -ForegroundColor Green
Write-Host "Para iniciar el servidor ejecuta:"
Write-Host "  .\scripts\dev.ps1"
Write-Host ""
