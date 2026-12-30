# dotfiles

managed by [mise](https://mise.jdx.dev/) (`mise dotfiles` / `mise bootstrap`)

## File structure

```bash
.
├── mise # dotfiles.root (mirrors $HOME)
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

- [Homebrew](https://brew.sh/)
- [mise](https://mise.jdx.dev/) (`brew install mise`)
- Download fonts from [UDEV Gothic 35NFLG](https://github.com/yuru7/udev-gothic)

### Installation

`dotfiles.root` is fixed to `~/dev/src/github.com/kazk1018/dotfiles/mise`, so clone the repository there.

```bash
# clone
git clone https://github.com/kazk1018/dotfiles.git ~/dev/src/github.com/kazk1018/dotfiles

# link the global mise config
mkdir -p ~/.config/mise
ln -s ~/dev/src/github.com/kazk1018/dotfiles/mise/.config/mise/config.toml ~/.config/mise/config.toml

# apply (packages, dotfiles, macOS defaults, tools)
mise bootstrap
```
