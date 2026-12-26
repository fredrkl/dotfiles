# Dotfiles Repository

This repository contains my personal configuration files (dotfiles) for various
tools and applications. These dotfiles help to set up a consistent development
environment across different machines.

## Dependencies

The config file will setup completions and PATH exports for the following
tools:

- Dotnet SDK
- Homebrew
- zsh

## Contents

- **.zshrc**: Configuration file for Zsh shell.
- **.zshrc-wsl**: Configuration file for Zsh shell running on Windows.
- **.gitconfig**: Configuration file for Git.
- **.tmux.conf**: Configuration file for Tmux.
- **.vimrc**: Configuration file for Vim.

## Installation

To set up these dotfiles on your machine, follow these steps:

### Clone the repository

```sh
git clone https://github.com/yourusername/dotfiles.git ~/dotfiles
```

### Navigate to the dotfiles directory

```sh
cd ~/dotfiles
```

### Run the setup script to create symlinks

```sh
./setup.sh
   ```

> ⚠️ **Warning:** You might need to run the script multiple times to ensure
> _kubectl_ picks up _krew_.

### Adding gpg signing key

```sh
gpg --list-keys --keyid-format LONG
```

### Setting up Tmux (Optional)

Run the following:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm 
```

When you start tmux, press ```prefix + I``` to install all the plugins. Which
in my setup is:

```bash
ctrl + a + I
```

### Setting up Rex (Optional)

Rex is a tmux replacement, and comes bundled with ghosty. There are no homebrew
packages for it, so you will need to install it from their website:
<https://www.superlogical.com/rex>.

## Cloning out Azure DevOps Repos

```bash
git clone -c core.sshCommand="ssh -i ~/.ssh/id_rsa -o IdentitiesOnly=yes" git@ssh.dev...
```

## Contributing

If you have any improvements or suggestions, please feel free to open an issue
or submit a pull request.

## License

This repository is licensed under the MIT License. See the [LICENSE](LICENSE)
file for more details.
