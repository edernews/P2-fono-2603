# Script de Configuração e Publicação do Repositório
# Este script inicializa o Git, faz o commit inicial e conecta ao GitHub.

Write-Host "--- Iniciando Preparação do Repositório ---" -ForegroundColor Cyan

# 1. Verificar se o Git está instalado
if (!(Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host "ERRO: Git não encontrado no seu sistema. Por favor, instale o Git e tente novamente." -ForegroundColor Red
    exit
}

# 2. Inicializar repositório local
Write-Host "> Inicializando repositório Git local..."
git init

# 3. Adicionar arquivos
Write-Host "> Adicionando arquivos ao index..."
git add .

# 4. Criar commit inicial
Write-Host "> Criando commit inicial..."
git commit -m "Initial commit: Landing Page structure, assets, and project configuration"

# 5. Configurar branch principal
git branch -M main

# 6. Conectar ao repositório remoto
Write-Host "> Conectando ao repositório remoto: https://github.com/edernews/P2-fono-2603.git"
git remote add origin https://github.com/edernews/P2-fono-2603.git

Write-Host "--- Repositório pronto para publicação! ---" -ForegroundColor Green
Write-Host "Para enviar os arquivos para o GitHub, execute o comando abaixo:" -ForegroundColor Yellow
Write-Host "git push -u origin main" -ForegroundColor White
