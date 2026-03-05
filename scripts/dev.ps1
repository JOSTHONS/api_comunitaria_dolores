Write-Host "Iniciando API Comunitaria Dolores Hidalgo (Desarrollo)" -ForegroundColor Cyan

# Verificar que existe .env, si no, crear desde ejemplo
if (-Not (Test-Path ".env")) {
    Write-Host "Creando archivo .env desde .env.example" -ForegroundColor Yellow
    Copy-Item ".env.example" ".env"
    Write-Host "Revisa y configura las variables en .env" -ForegroundColor Yellow
}

# Crear directorio de logs si no existe
if (-Not (Test-Path "logs")) {
    New-Item -ItemType Directory -Force -Path "logs" | Out-Null
}

Write-Host "Servidor iniciado en http://localhost:5000" -ForegroundColor Green
Write-Host "Logs en logs/api.log" -ForegroundColor Green

# Ejecutar la aplicacion usando el Python del entorno virtual
& ".\venv\Scripts\python.exe" run.py
