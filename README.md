# dotfiles

managed by [mise](https://mise.jdx.dev/) (`mise dotfiles` / `mise bootstrap`)

## File structure

```bash
.
├── install.sh # bootstrap script
├── mise # dotfiles.root (mirrors $HOME)
│   ├── .zshenv
│   └── .config
│       ├── ghostty
│       ├── git
│       ├── helix
│       ├── mise # config.toml: tools, [dotfiles], [bootstrap]
│       ├── sheldon
│       ├── starship.toml
│       └── zsh
└── README.md
```

## Usage

### Prerequisites

- Download fonts from [UDEV Gothic 35NFLG](https://github.com/yuru7/udev-gothic)

### Installation

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/kazk1018/dotfiles/main/install.sh)"
```

[`install.sh`](./install.sh) runs the following steps, skipping any that are already done:

1. Install [Homebrew](https://brew.sh/) (which also brings git via the Command Line Tools)
2. Install [mise](https://mise.jdx.dev/) with Homebrew
3. Clone this repository to `~/dev/src/github.com/kazk1018/dotfiles` (`dotfiles.root` points here)
4. Link `~/.config/mise/config.toml` to the repository (an existing file is backed up)
5. Run `mise bootstrap` (packages, dotfiles, macOS defaults, tools)
