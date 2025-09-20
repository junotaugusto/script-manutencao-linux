#!/bin/bash

# --- Cores ---
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # Sem Cor

# --- Funções de Estilo ---

# Função para imprimir uma linha divisória que preenche a largura do terminal
print_divider() {
    local width=$(tput cols)
    printf "%*s\n" "$width" "" | tr ' ' '='
}

# Função para imprimir texto com efeito de máquina de escrever (sem pular linha no final)
typewriter_print() {
    local text="$1"
    local delay=0.03

    for (( i=0; i<${#text}; i++ )); do
        # Usando printf para mais compatibilidade que 'echo -n'
        printf "%s" "${text:$i:1}"
        sleep $delay
    done
}

# --- Funções de Manutenção ---

funcao_atualizar() {
    print_divider
    echo -n -e "${YELLOW}" # Ativa a cor
    typewriter_print "ATUALIZANDO PACOTES..."
    echo -e "${NC}" # Reseta a cor e pula a linha
    sleep 1
    apt update && apt upgrade -y
}

funcao_limpar_pacotes() {
    print_divider
    echo -n -e "${YELLOW}"
    typewriter_print "REMOVENDO PACOTES DESNECESSARIOS..."
    echo -e "${NC}"
    sleep 1
    apt autoremove -y
    apt autoclean
}

funcao_limpar_logs() {
    print_divider
    echo -n -e "${YELLOW}"
    typewriter_print "REMOVENDO LOGS ANTIGOS (+7 DIAS)..."
    echo -e "${NC}"
    sleep 1
    find /var/log -type f -name "*.log" -mtime +7 -delete
}

funcao_testar_conexao() {
    print_divider
    echo -n -e "${YELLOW}"
    typewriter_print "TESTANDO SUA CONEXAO..."
    echo -e "${NC}"
    sleep 1
    ping -c 5 google.com
}

# --- Início do Script Principal ---

if [[ $EUID -ne 0 ]]; then
   echo -e "${YELLOW}ERRO: Este script precisa ser executado com privilégios de root (use sudo).${NC}"
   exit 1
fi

clear
print_divider
echo -n -e "${GREEN}" # Ativa a cor verde
typewriter_print "Bem vindo ao assistente de manutenção do sistema!"
echo -e "${NC}" # Reseta a cor e pula a linha
print_divider
read -p "Você deseja iniciar a manutenção agora? (S/N): " resposta_inicial

case "$resposta_inicial" in
    [sS]|[sS][iI][mM])
        echo
        funcao_atualizar
        funcao_limpar_pacotes
        funcao_limpar_logs
        funcao_testar_conexao
        print_divider
        echo -n -e "${GREEN}"
        typewriter_print "MANUTENÇÃO CONCLUÍDA!"
        echo -e "${NC}"
        print_divider
        ;;
    [nN]|[nN][aA][oO])
        echo "Manutenção cancelada pelo usuário."
        ;;
    *)
        echo "Resposta inválida. Saindo."
        ;;
esac

echo
read -p "Deseja limpar a tela agora? (S/N): " resposta_final
case "$resposta_final" in
    [sS])
        clear
        ;;
    *)
        echo -n -e "" # Apenas para garantir que o cursor esteja na linha correta
        typewriter_print "Ok, não irei limpar a tela."
        echo "" # Pula a linha no final
        ;;
esac
