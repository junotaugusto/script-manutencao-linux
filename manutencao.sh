#!/bin/bash

# --- Cores ---
# Define variáveis para os códigos de cores, para facilitar o uso.
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # Sem Cor (para resetar)

# --- Funções ---
# Cada bloco de lógica agora é uma função independente.

# Função para atualizar os pacotes do sistema
funcao_atualizar() {
    echo -e "${YELLOW}==================== ATUALIZANDO PACOTES ====================${NC}"
    sleep 1
    apt update && apt upgrade -y
}

# Função para limpar pacotes desnecessários
funcao_limpar_pacotes() {
    echo -e "${YELLOW}==================== REMOVENDO PACOTES DESNECESSARIOS ====================${NC}"
    sleep 1
    apt autoremove -y
    apt autoclean
}

# Função para limpar logs antigos
funcao_limpar_logs() {
    echo -e "${YELLOW}==================== REMOVENDO LOGS ANTIGOS (+7 DIAS) ====================${NC}"
    sleep 1
    # Usando -delete em vez de -exec rm, é um pouco mais seguro e eficiente
    find /var/log -type f -name "*.log" -mtime +7 -delete
}

# Função para testar a conectividade com a internet
funcao_testar_conexao() {
    echo -e "${YELLOW}==================== TESTANDO SUA CONEXAO ====================${NC}"
    sleep 1
    ping -c 5 google.com
}

# --- Início do Script Principal ---

# 1. Verificação de Privilégios (se não for root, sai do script)
if [[ $EUID -ne 0 ]]; then
   echo -e "${YELLOW}ERRO: Este script precisa ser executado com privilégios de root (use sudo).${NC}" 
   exit 1
fi

# 2. Início da Interação com o Usuário
clear
echo -e "${GREEN}Bem vindo ao assistente de manutenção do sistema!${NC}"
read -p "Você deseja iniciar a manutenção agora? (S/N): " resposta_inicial

# Usando 'case' para tratar a resposta de forma mais elegante
case "$resposta_inicial" in
    [sS]|[sS][iI][mM]) # Aceita 's', 'S', 'sim', 'Sim', etc.
        echo -e "${GREEN}Iniciando manutenção...${NC}"
        funcao_atualizar
        funcao_limpar_pacotes
        funcao_limpar_logs
        funcao_testar_conexao
        echo -e "${GREEN}==================== MANUTENÇÃO CONCLUÍDA ====================${NC}"
        ;;
    [nN]|[nN][aA][oO]) # Aceita 'n', 'N', 'nao', 'Nao', etc.
        echo "Manutenção cancelada pelo usuário."
        ;;
    *) # Qualquer outra resposta
        echo "Resposta inválida. Saindo."
        ;;
esac

# 3. Limpeza final da tela
read -p "Deseja limpar a tela agora? (S/N): " resposta_final
case "$resposta_final" in
    [sS])
        clear
        ;;
    *)
        echo "Ok, não irei limpar a tela."
        ;;
esac
