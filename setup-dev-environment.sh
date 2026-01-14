#!/bin/bash
# Script completo para configurar ambiente de trabajo en Rocky Linux/RHEL

echo "🔄 Actualizando sistema..."
sudo dnf update -y

echo "📦 Instalando herramientas básicas..."
sudo dnf install git nmap -y

echo "☁️ Instalando AWS CLI..."
sudo dnf install awscli -y

echo "🏗️ Instalando Terraform..."
sudo dnf config-manager --add-repo https://rpm.releases.hashicorp.com/RHEL/hashicorp.repo
sudo dnf install terraform -y

echo "🐳 Instalando Docker..."
sudo dnf config-manager --add-repo https://download.docker.com/linux/centos/docker-ce.repo
sudo dnf install docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin -y
sudo systemctl start docker
sudo systemctl enable docker
sudo usermod -aG docker $USER

echo "✅ Verificando instalaciones..."
git --version
aws --version
terraform --version
docker --version
docker compose version
nmap --version

echo "🎉 Ambiente listo para usar!"
echo "💡 Para usar Docker sin sudo, ejecuta: newgrp docker"
