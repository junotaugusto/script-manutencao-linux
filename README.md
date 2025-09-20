# Script de Manutenção para Sistemas Debian-based

## 📖 Sobre

Este é um script de Shell (Bash) projetado para automatizar tarefas rotineiras de manutenção em sistemas operacionais baseados em Debian (como Ubuntu, Mint, etc.). O script é interativo, seguro e fornece feedback visual ao usuário.

## Funcionalidades

-   **Atualização do Sistema:** Sincroniza a lista de pacotes (`apt update`) e atualiza os pacotes instalados (`apt upgrade`).
-   **Limpeza de Pacotes:** Remove pacotes órfãos (`autoremove`) e limpa o cache de pacotes baixados (`autoclean`).
-   **Limpeza de Logs:** Apaga arquivos de log com mais de 7 dias do diretório `/var/log` para economizar espaço.
-   **Teste de Conectividade:** Realiza um teste de `ping` para o `google.com` para verificar a conexão com a internet.
-   **Interface Amigável:** Usa cores para melhorar a legibilidade e solicita a confirmação do usuário antes de iniciar.
-   **Segurança:** Verifica se o script está sendo executado com privilégios de root (`sudo`) antes de começar.

##  Como Usar

1.  Clone o repositório:
    ```bash
    git clone [https://github.com/SEU-USUARIO/script-manutencao-linux.git](https://github.com/SEU-USUARIO/script-manutencao-linux.git)
    ```
2.  Navegue até o diretório:
    ```bash
    cd script-manutencao-linux
    ```
3.  Dê permissão de execução ao script:
    ```bash
    chmod +x manutencao.sh
    ```
4.  Execute o script com `sudo`:
    ```bash
    sudo ./manutencao.sh
    ```

## ⚙️Automação (Execução Diária)

Para que o script verifique a necessidade de manutenção uma vez por dia ao abrir o terminal, adicione o seguinte bloco de código ao final do seu arquivo `~/.bashrc`:

```bash
# --- Verificador de Manutenção Diária ---
CHECK_FILE="$HOME/.last_maintenance_check"
TODAY=$(date +%Y-%m-%d)
SCRIPT_PATH="$HOME/script-manutencao-linux/manutencao.sh"

if [ ! -f "$CHECK_FILE" ] || [ "$(cat "$CHECK_FILE" 2>/dev/null)" != "$TODAY" ]; then
    if [ -f "$SCRIPT_PATH" ]; then
        sudo "$SCRIPT_PATH"
        echo "$TODAY" > "$CHECK_FILE"
    fi
fi
# --- Fim do Verificador ---
