#!/bin/bash

echo "==== SCRIPT PARA SUBIR PROYECTO A GITHUB ===="

# Eliminar carpeta .git si existe
if [ -d ".git" ]; then
    echo "Eliminando carpeta .git antigua..."
    rm -rf .git
fi

# Crear archivo .gitignore básico para Node, React y FullStack
echo "Creando .gitignore..."
cat > .gitignore <<EOL
# Node modules
node_modules/

# Logs
logs
*.log
npm-debug.log*
yarn-debug.log*
yarn-error.log*

# Env files
.env

# React build
/build
/dist

# Sistema operativo
.DS_Store
Thumbs.db

# Otros
.vscode/
.idea/
EOL

echo ".gitignore creado."

# Inicializar repositorio git nuevo
echo "Inicializando repositorio git..."
git init

# Añadir todos los archivos
git add .

# Primer commit
git commit -m "Primer commit - Proyecto subido con script"

# Pedir URL remoto al usuario
read -p "Pegá la URL del repositorio remoto (ejemplo: https://github.com/usuario/repositorio.git): " REMOTE_URL

# Añadir remoto origin
git remote add origin $REMOTE_URL

# Subir a main (si da error usar master)
echo "Subiendo al repositorio remoto..."
git branch -M main
git push -u origin main

echo "Proyecto subido con éxito a $REMOTE_URL"
