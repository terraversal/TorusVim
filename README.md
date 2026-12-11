# TorusVim

The perfect Neovim config for users who secretly don't use Neovim.

## Installation

> Currently only available for macOS (and/or Linux as far as I'm aware)

To stop programming and start pretending, run `nvim --version` to make sure that Neovim is the latest stable or nightly version. You should also have the following tools:

* Neovim
* git
* unzip
* make
* C Compiler (like clang)
* ripgrep
* tree-sitter
* fd-find
* Package manager (like homebrew, if you need to install any external dependencies in the future)

You should also probably have these:

* Nerd font
* Ghostty

**Before installing, make sure you backup your config (if you have one) and install this on an empty and untouched version Neovim--not an already configured one.**

`git clone https://github.com/terraversal/torusvim "${XDG_CONFIG_HOME:-$HOME/.config}"/nvim`

Then run:

`nvim`

## Usage

```daily-encounter

person: "What code editor do you use?"
you: "I use TorusVim."

```

> Does not work on people who are aware of TorusVim.

## FAQ

### Is this an actually good config?

Yes. While this *can be* and is mostly used for Neovim pretenders, it may also be used for Neovim pretenders-pretenders, who dare to daily drive with it.

### What if I already have a configuration?

Then you're a Neovim pretenders-pretender, and you probably know that you should backup your config somewhere, and then install it. But if you're a Neovim non-pretender, you should overwrite your entire configuration and replace it with this one, because it's the only one you need. 

## License

This project is licensed under the Apache 2.0 License. See [LICENSE](LICENSE.md) for more details.
