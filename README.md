# dotfiles

Minhas configurações para **Arch Linux** com **Hyprland** (Wayland), gerenciadas com [GNU Stow](https://www.gnu.org/software/stow/).

## Conteúdo

| Pacote   | Destino                         | Descrição                                                        |
| -------- | ------------------------------- | ---------------------------------------------------------------- |
| `hypr`   | `~/.config/hypr/hyprland.lua`   | Config do Hyprland em Lua: monitores, tema escuro, input, binds |
| `waybar` | `~/.config/waybar/`             | Barra superior minimalista em vidro fosco e menu de energia      |
| `nvim`   | `~/.config/nvim/`               | Neovim em Lua (baseado em [selan/neovim](https://codeberg.org/selan/neovim)) |
| `kitty`  | `~/.config/kitty/`              | Terminal translúcido com tema gerenciado pelo seletor de paletas |
| `zsh`    | `~/.zshrc`                      | Starship, autosuggestions, syntax highlighting e histórico      |
| `input`  | `~/.XCompose`, `~/.config/fcitx5/`, `~/.config/{code,chrome}-flags.conf` | fcitx5 + XCompose: ç com `us-intl` no Chrome/VS Code |

Além disso:

- `pkglist.txt` — pacotes dos repositórios oficiais
- `aurlist.txt` — pacotes do AUR

## Instalação

```sh
# 1. Clonar
git clone https://github.com/Gabrielrc11/dotfiles.git ~/dotfiles
cd ~/dotfiles

# 2. Pacotes oficiais
sudo pacman -S --needed - < pkglist.txt

# 3. Pacotes do AUR (requer yay)
yay -S --needed - < aurlist.txt

# 4. Criar os symlinks
stow hypr input kitty nvim waybar zsh
```

Se já existirem arquivos no destino, o Stow vai acusar conflito. Faça backup e remova-os antes, ou use `stow --adopt` (que move os arquivos existentes para dentro do repositório — confira com `git diff` depois).

Para remover os links de um pacote: `stow -D <pacote>`.

### Atualizar as listas de pacotes

```sh
pacman -Qqen > pkglist.txt   # pacotes nativos instalados explicitamente
pacman -Qqem > aurlist.txt   # pacotes externos (AUR)
```

## Destaques

### Hyprland

- Dois monitores: notebook (`eDP-1`, 60 Hz) e AOC externo (`HDMI-A-1`, 100 Hz), ambos com escala 1.20
- Tema escuro para GTK (`adw-gtk3-dark`) e Qt (`qt6ct`)
- Layouts de teclado `br` e `us-intl`, alternando com `Super + Espaço`
- Gesto de 3 dedos na horizontal para trocar de workspace

Atalhos principais (`Super` = tecla Windows):

| Atalho                    | Ação                                  |
| ------------------------- | ------------------------------------- |
| `Super + Q`               | Terminal (kitty)                      |
| `Super + E`               | Gerenciador de arquivos (Dolphin)     |
| `Super + R`               | Launcher (hyprlauncher)               |
| `Super + C`               | Fechar janela                         |
| `Super + V`               | Alternar janela flutuante             |
| `Super + J`               | Alternar divisão (dwindle)            |
| `Super + setas`           | Mover foco                            |
| `Super + 1–0`             | Ir para workspace                     |
| `Super + Shift + 1–0`     | Mover janela para workspace           |
| `Super + S`               | Workspace especial (scratchpad)       |
| `Super + Shift + S`       | Captura de área para o clipboard      |
| `Super + Shift + T`       | Seletor de temas (`theme.sh`)         |
| `Super + M`               | Sair do Hyprland                      |

### Temas

A paleta de cores é unificada entre **Hyprland**, **Waybar**, **Kitty**, **Hyprlock** e **Hyprlauncher** (`hyprtoolkit`) através do script `~/.config/hypr/scripts/theme.sh`, com os seguintes presets em `hypr/.config/hypr/themes/`:

- **Catppuccin Mocha** (`catppuccin-mocha`, padrão)
- **Nightfox** (`nightfox`)
- **Tokyo Night** (`tokyo-night`)
- **Gruvbox Dark** (`gruvbox-dark`)
- **Rosé Pine** (`rose-pine`)
- **Kanagawa Wave** (`kanagawa-wave`)
- **Nord** (`nord`)
- **Everforest Dark** (`everforest-dark`)

Uso:

- `Super + Shift + T` (ou `~/.config/hypr/scripts/theme.sh` sem argumentos): abre o menu no `hyprlauncher` para escolher e aplicar o tema ao vivo
- `~/.config/hypr/scripts/theme.sh <slug>`: aplica diretamente (ex.: `catppuccin-mocha`, `tokyo-night`)
- `~/.config/hypr/scripts/theme.sh --list` / `--current`: lista as paletas disponíveis ou mostra a ativa
- Para adicionar uma nova paleta, crie um arquivo `hypr/.config/hypr/themes/<slug>.sh` seguindo as variáveis de `catppuccin-mocha.sh` ou `nightfox.sh`

### Waybar

- Barra superior fina em vidro fosco estilo macOS com cápsula central para relógio e mídia
- Workspaces, relógio com calendário, CPU/RAM/temperatura, layout do teclado, volume, brilho, perfil de energia e bateria
- Menu de energia (`scripts/power.sh`) usando o `hyprlauncher` em modo dmenu, com confirmação antes de desligar/reiniciar/sair

### Zsh

- Prompt [Starship](https://starship.rs/)
- Plugins `zsh-autosuggestions` e `zsh-syntax-highlighting` (pacotes do Arch)
- Histórico de 50 mil comandos, compartilhado entre terminais e com data/hora
- `fastfetch` ao abrir o terminal

## Requisitos

- Arch Linux (ou derivado)
- `stow`, `yay`
- Fonte com ícones Nerd Font (`ttf-jetbrains-mono-nerd`) para os ícones da Waybar
