# Script de despliegue automático en AWS EC2 para Windows
# Uso: .\deploy.ps1 -KeyPath "ruta-clave.pem" -Instance "usuario@ip-instancia"

param(
    [Parameter(Mandatory=$true)]
    [string]$KeyPath,
    
    [Parameter(Mandatory=$true)]
    [string]$Instance
)

Write-Host "🚀 Iniciando despliegue en EC2..." -ForegroundColor Green

# Subir archivos a EC2
Write-Host "📤 Subiendo archivos a EC2..." -ForegroundColor Yellow
scp -i $KeyPath -r app.js,package.json,package-lock.json,Dockerfile,docker-compose.yml,.dockerignore ${Instance}:/home/ubuntu/app/

# Ejecutar comandos en EC2
Write-Host "🔨 Construyendo y ejecutando contenedor Docker..." -ForegroundColor Yellow
$remoteCommands = @"
cd /home/ubuntu/app
docker stop hola-mundo 2>/dev/null || true
docker rm hola-mundo 2>/dev/null || true
docker build -t hola-mundo-ec2-docker .
docker run -d -p 3000:3000 --name hola-mundo --restart unless-stopped hola-mundo-ec2-docker
docker ps
"@

ssh -i $KeyPath $Instance $remoteCommands

Write-Host "✅ Despliegue completado!" -ForegroundColor Green
$ip = $Instance -replace ".*@", ""
Write-Host "🌐 La aplicación está disponible en http://${ip}:3000" -ForegroundColor Cyan

