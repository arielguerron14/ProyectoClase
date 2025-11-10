#!/bin/bash

# Script de despliegue automático en AWS EC2
# Uso: ./deploy.sh <ruta-clave.pem> <usuario@ip-instancia>

if [ $# -lt 2 ]; then
    echo "Uso: $0 <ruta-clave.pem> <usuario@ip-instancia>"
    exit 1
fi

KEY_PATH=$1
INSTANCE=$2

echo "🚀 Iniciando despliegue en EC2..."

# Subir archivos a EC2
echo "📤 Subiendo archivos a EC2..."
scp -i $KEY_PATH -r app.js package.json package-lock.json Dockerfile docker-compose.yml .dockerignore $INSTANCE:/home/ubuntu/app/

# Ejecutar comandos en EC2
echo "🔨 Construyendo y ejecutando contenedor Docker..."
ssh -i $KEY_PATH $INSTANCE << 'EOF'
cd /home/ubuntu/app
docker stop hola-mundo 2>/dev/null || true
docker rm hola-mundo 2>/dev/null || true
docker build -t hola-mundo-ec2-docker .
docker run -d -p 3000:3000 --name hola-mundo --restart unless-stopped hola-mundo-ec2-docker
docker ps
EOF

echo "✅ Despliegue completado!"
echo "🌐 La aplicación está disponible en http://$(echo $INSTANCE | cut -d'@' -f2):3000"

