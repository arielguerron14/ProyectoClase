# Hola Mundo - Docker y AWS EC2

Aplicación Node.js simple con Express desplegada en Docker y AWS EC2.

## Requisitos

- Node.js (v18 o superior)
- Docker
- AWS CLI (para despliegue en EC2)

## Instalación Local

```bash
npm install
npm start
```

La aplicación estará disponible en `http://localhost:3000`

## Construcción de la Imagen Docker

```bash
docker build -t hola-mundo-ec2-docker .
```

## Ejecutar con Docker

```bash
docker run -p 3000:3000 hola-mundo-ec2-docker
```

## Ejecutar con Docker Compose

```bash
docker-compose up -d
```

## Despliegue en AWS EC2

### 1. Preparar la instancia EC2

```bash
# Conectarse a la instancia EC2
ssh -i tu-clave.pem ubuntu@tu-instancia-ec2

# Instalar Docker
sudo apt-get update
sudo apt-get install -y docker.io docker-compose

# Agregar usuario a grupo docker
sudo usermod -aG docker ubuntu
# Cerrar sesión y volver a conectar
```

### 2. Subir el código a EC2

```bash
# Desde tu máquina local
scp -i tu-clave.pem -r . ubuntu@tu-instancia-ec2:/home/ubuntu/app
```

### 3. Construir y ejecutar en EC2

```bash
# En la instancia EC2
cd /home/ubuntu/app
docker build -t hola-mundo-ec2-docker .
docker run -d -p 3000:3000 --name hola-mundo hola-mundo-ec2-docker
```

### 4. Configurar Security Group

Asegúrate de que el Security Group de tu instancia EC2 permita tráfico entrante en el puerto 3000 (o el puerto que uses).

### 5. Acceder a la aplicación

Visita `http://tu-ip-publica-ec2:3000`

## Script de Despliegue Automático

Puedes usar el script `deploy.sh` para automatizar el despliegue:

```bash
chmod +x deploy.sh
./deploy.sh tu-clave.pem ubuntu@tu-instancia-ec2
```

