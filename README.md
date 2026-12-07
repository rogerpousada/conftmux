# conftmux

Configuração personalizada do **tmux** (testada no **tmux 3.4**), com esquema de cores baseado no tema **Solarized 256**, barra de status informativa, suporte ao modo **Vi** e atalhos práticos para divisão e gerenciamento de painéis e janelas.

---

## Instalação e Uso

### Instalação automática via `curl` (recomendada)

Execute o comando abaixo para baixar e instalar automaticamente o `.tmux.conf` na sua pasta pessoal (`~/.tmux.conf`), gerando backup caso já exista um arquivo anterior:

```bash
curl -fsSL https://raw.githubusercontent.com/rogerpousada/conftmux/main/install.sh | bash
```

Ou baixe diretamente apenas o arquivo `.tmux.conf` via `curl`:

```bash
curl -fsSL https://raw.githubusercontent.com/rogerpousada/conftmux/main/.tmux.conf -o ~/.tmux.conf
```

### Instalação manual (repositório clonado)

1. Copie (ou crie um link simbólico) do arquivo `.tmux.conf` do repositório para a sua pasta pessoal:

   ```bash
   cp .tmux.conf ~/.tmux.conf
   ```

   Ou com link simbólico:

   ```bash
   ln -sf "$(pwd)/.tmux.conf" ~/.tmux.conf
   ```

2. Caso já esteja com uma sessão do tmux aberta, recarregue a configuração com:

   - Atalho configurado: `Ctrl+b` seguido de `r`
   - Ou via terminal: `tmux source-file ~/.tmux.conf`

---

## Prefixo de Comandos

| Configuração | Valor | Descrição |
| --- | --- | --- |
| `prefix` | `C-b` (`Ctrl+b`) | Utiliza o prefixo padrão do tmux (substituindo o antigo `Ctrl+a`). |
| `unbind-key C-a` | — | Remove o vínculo anterior da tecla `C-a` na tabela de prefixo. |
| `bind-key C-b send-prefix` | `Ctrl+b` `Ctrl+b` | Envia o comando de prefixo para uma sessão tmux aninhada dentro de outra sessão tmux. |

---

## Atalhos Personalizados

Todos os atalhos abaixo devem ser pressionados após o prefixo **`Ctrl+b`**:

| Atalho | Comando no `.tmux.conf` | Ação |
| --- | --- | --- |
| `Ctrl+b` `\|` | `bind-key \| split-window -h` | Divide o painel atual horizontalmente (lado a lado). |
| `Ctrl+b` `-` | `bind-key - split-window` | Divide o painel atual verticalmente (um acima do outro). |
| `Ctrl+b` `m` | `bind m set-window-option main-pane-height 60\; select-layout main-horizontal` | Aplica o layout `main-horizontal` definindo a altura do painel principal em 60%. |
| `Ctrl+b` `C` | `bind-key C command-prompt -p "Novo nome da tab: " "new-window -n '%%'"` | Abre um prompt solicitando um nome e cria uma nova janela (`tab`) com esse nome. |
| `Ctrl+b` `r` | `bind r source-file ~/.tmux.conf \; display-message "Config reloaded..."` | Recarrega `~/.tmux.conf` em tempo real e exibe a mensagem `"Config reloaded..."`. |
| `Ctrl+b` `e` | `bind e set-window-option synchronize-panes` | Ativa/desativa a sincronização de digitação entre todos os painéis da janela atual. |

---

## Aparência e Cores (Solarized 256)

As opções de estilo utilizam a sintaxe moderna (`*-style`, compatível com `tmux >= 2.9`):

| Elemento | Opção | Configuração aplicada |
| --- | --- | --- |
| Barra de status | `status-style` | `fg=colour136,bg=colour235` (texto amarelo sobre fundo escuro) |
| Janela inativa na barra | `window-status-style` | `fg=colour244,bg=default` |
| Janela ativa na barra | `window-status-current-style` | `fg=colour166,bg=default` (destaque em laranja) |
| Borda de painel inativo | `pane-border-style` | `fg=colour235` |
| Borda de painel ativo | `pane-active-border-style` | `fg=colour240` |
| Mensagens do tmux | `message-style` | `fg=colour166,bg=colour235` |
| Números dos painéis (`Ctrl+b` `q`) | `display-panes-active-colour` / `display-panes-colour` | Painel ativo em `colour33` (azul) e demais em `colour166` (laranja) |
| Relógio (`Ctrl+b` `t`) | `clock-mode-colour` | `yellow` |

---

## Barra de Status

- **`status-interval 1`**: Atualiza as informações da barra a cada 1 segundo.
- **`status-justify centre`**: Centraliza a lista de janelas abertas na barra.
- **Lado esquerdo (`status-left`, limite `20` caracteres)**: Exibe `usuário@hostname` (sem domínio) em verde (`#[fg=green]#(whoami)@#(hostname | cut -d"." -f1)#[default]`).
- **Lado direito (`status-right`, limite `140` caracteres)**:
  - Uso de memória e CPU via `tmux-mem-cpu-load -i 1` (exibido quando a ferramenta está instalada no sistema);
  - Tempo de atividade (`uptime`) em vermelho;
  - Dia da semana e horário (`%a%l:%M:%S %p`) em branco;
  - Data no formato `YYYY-MM-DD` (`%Y-%m-%d`) em azul.

---

## Comportamento de Janelas, Painéis e Navegação

| Opção | Valor | Efeito |
| --- | --- | --- |
| `mode-keys` / `status-keys` | `vi` | Habilita atalhos estilo **Vi** no modo de cópia e no prompt de comandos do tmux. |
| `base-index` | `1` | Inicia a numeração das janelas em `1` (em vez de `0`), facilitando o acesso com `Ctrl+b` `1..9`. |
| `history-limit` | `100000` | Aumenta o buffer de rolagem para 100.000 linhas (sobrescreve o valor `4096` definido no início do arquivo). |
| `escape-time` | `0` | Remove o atraso ao pressionar `Esc`, evitando lentidão ao alternar modos no Vim/Neovim. |
| `repeat-time` | `1000` | Define 1000 ms (1 segundo) de janela para repetir teclas de atalho após o prefixo. |
| `aggressive-resize` | `on` | Redimensiona janelas com base no cliente que está visualizando aquela janela, e não pelo menor cliente conectado à sessão. |
| `monitor-activity` / `visual-activity` | `on` | Destaca visualmente na barra quando há atividade em outra janela. |
| `mouse` | `off` | Mantém o controle por mouse desativado. |
| `automatic-rename` / `allow-rename` | `on` | Restabelece a renomeação automática das abas/janelas conforme o processo em execução (e sequências de renomeação enviadas por programas). |

---

## Observações Técnicas e Compatibilidade (`tmux 3.4`)

1. **Atualização para sintaxe moderna do tmux**:
   - Opções legadas `status-bg`/`fg`/`attr`, `window-status-fg`/`bg`, `window-status-current-fg`/`bg`, `pane-border-fg`, `pane-active-border-fg` e `message-bg`/`fg` foram convertidas para `*-style`.
   - As opções removidas `mode-mouse` e `mouse-select-pane` foram substituídas por `set -g mouse off`.
   - As linhas `status-utf8 on` foram removidas (UTF-8 é habilitado automaticamente desde o tmux 2.2).
   - Corrigido o erro de digitação `#[defaukt]` para `#[default]` em `status-left`.
2. **Bloco condicional `# from powerline` (linhas 117–125)**:
   - O arquivo preserva um bloco legado com `run-shell` e `if-shell` que originalmente tentava rebindar `c`, `s`, `"`, `v` e `%` com `-c "#{pane_current_path}"` para `tmux >= 1.8`.
   - Como a expressão `[$TMUX_VERSION_MAJOR ...]` não possui espaços após `[` e antes de `]`, o shell retorna erro nessa condição e os atalhos padrão de `c`, `s`, `"` e `%` permanecem inalterados no `tmux 3.4`.
