# Dotfiles DEV Config

## Windows Manager

[MAC - AeroSpace](https://github.com/nikitabobko/AeroSpace)

### Karabiner-Elements

AeroSpace's workspace bindings need [Karabiner-Elements](https://karabiner-elements.pqrs.org).
AeroSpace listens for combinations you never press:
`ctrl-alt-shift-cmd-1`…`9` switches workspace and `ctrl-alt-cmd-1`…`9` moves the window.
Karabiner sends these when you press Option+number and Option+Shift+number.
This leaves Option+number free for Linear, where Ctrl(+Shift)+number is sent as Option(+Shift)+number.

```
brew install --cask karabiner-elements
```

After running `./stow.sh` (see [Config](#config)):

1. Open Karabiner-Elements and allow its driver and Privileged Daemons when macOS asks.
2. In System Settings → Privacy & Security, turn on Karabiner-Core-Service under Input Monitoring and Accessibility.
   If it isn't listed, click **+** and add `/Applications/Karabiner-Elements.app/Contents/Helpers/Karabiner-Core-Service.app`.
3. In Karabiner-Elements → Complex Modifications → Add predefined rule, enable both "AeroSpace and Linear shortcuts" rules and "Caps Lock to Escape".
   Karabiner bypasses macOS's Modifier Keys setting, so Caps Lock → Escape has to be set here.

Until the rules are on, Option+number won't switch workspaces.
`~/.config/karabiner/karabiner.json` isn't stowed because Karabiner rewrites it when its settings change.

## Shell

### Font

[JetBrainsMono Nerd Font](https://www.nerdfonts.com/font-downloads)

```
brew install --cask font-jetbrains-mono-nerd-font
```

WezTerm uses `JetBrainsMono Nerd Font`, not the `Mono` variant, which shrinks icons to one character cell.

### ZSH

```
sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
```

#### POWERLEVEL10K

```
git clone --depth=1 https://github.com/romkatv/powerlevel10k.git ${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}/themes/powerlevel10k
```

### Tmux

Clone package manager...

```
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

Link the config first (see [Config](#config)). `./stow.sh` also links the status bar scripts, `cpu.sh` and `ram.sh`, into `~/.tmux`. `ram.sh` only works on macOS.

Install packages, including `tmux-cpu`, which the status bar's CPU reading needs

```
~/.tmux/plugins/tpm/bin/install_plugins
# OR
<prefix> + I
```

### TODO CLI

[todo cli](https://github.com/todotxt/todo.txt-cli)

## IDE

### NvChad

[Install](https://nvchad.com/docs/quickstart/install)

- Neovim
- RipGrep (optionall)

## Lazy Git

To exit on esc, find file location of config as per [here](https://github.com/jesseduffield/lazygit/blob/master/docs/Config.md)

> Default path for the global config file:
>
> - Linux: `~/.config/lazygit/config.yml`
> - MacOS: `~/Library/Application\ Support/lazygit/config.yml`
> - Windows: `%LOCALAPPDATA%\lazygit\config.yml` (default location, but it will also be found in `%APPDATA%\lazygit\config.yml`

and save,

```
quitOnTopLevelReturn: true
```

## Config

Once everthing is installed, run this for custom config.
You may need to install `stow`.

```bash
git clone https://github.com/drer17/dotfiles.git ~/dotfiles
cd ~/dotfiles
./stow.sh
```
