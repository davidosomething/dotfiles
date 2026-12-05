<img alt="dotfiles" width="200" src="https://cdn.rawgit.com/davidosomething/dotfiles/master/meta/dotfiles-logo.png">

My dotfiles. <https://github.com/davidosomething/dotfiles>  
My [/uses] post may be of interest to you!

![terminal screenshot][screenshot]

> Screenshot of my Zsh prompt

| Tool              | Link                             |
| ----------------- | -------------------------------- |
| OS support        | Arch, macOS, Debian, Ubuntu      |
| Terminal emulator | [WezTerm](./wezterm/wezterm.lua) |
| Font              | [Maple Mono]                     |
| Shell             | [Zsh](./zsh/dot.zshrc)           |
| Shell plugins     | [Zinit](./zsh/zinit.zsh)         |
| Editor            | [Neovim](./nvim/README.md)       |
| Tooling/env       | [mise]                           |

- [XDG] compliance wherever possible to keep `$HOME` clean
  - See [Arch Linux wiki for XDG Base Directory Support]
  - See [Debian DotFilesList]
  - See [grawity's notes] and [environ notes]
- RC files for Lua, markdownlint, node, PHP, python, R, and others

## Installation

See macOS specific notes in [mac/README.md](./mac/README.md)

1. Install the dotfiles first.

    ```sh
    git clone https://github.com/davidosomething/dotfiles ~/.dotfiles
    ```

    Then, run the [bootstrap/symlink](./bootstrap/symlink) script.

1. Install [mise] with the official script (it self-updates afterwards).

    ```sh
    curl https://mise.run | sh
    ```

1. After symlinking, **start zsh or restart the shell** -- e.g. run `exec zsh`.
   (If zsh is not available, consider installing it with the system package
   manager. It is default on mac os.)  
   This will trigger `zinit` to install.  
   Once `mise` is installed you may see warnings about npm
   dependencies and env vars not defined.  
   - Define the env vars using a `zshrc` in `$LDOTDIR` or a local mise config or
     unversioned `~/.config/mise/conf.d/*.toml` file with `[env]` section.
   - You should also generate SSH keys using `sshkeygen` (ECDSA P-384, since
     GitHub offers no post-quantum auth keys) if you do not already have them.

1. `mise trust && mise install` to install mise-managed tools.

1. Run [bootstrap/cleanup](./bootstrap/cleanup) to clean up stray dotfiles, moving
   into their XDG Base Directory supported directories and deleting unnecessary
   things (with confirmation).

## Updating

`u` is an alias to [dot](./bin/dot). Use `u` without arguments for usage.

## Notes

- `bin/`
  - There's a [readme](./bin/README.md) in `bin/` describing each
    script/binary. This directory is in the `$PATH`.
- `git/`
  - The comment character is `#` instead of `;` so I can use Markdown
    in my commit messages without trimming the headers as comments. This is
    also reflected in a custom Vim highlighting syntax
- `nvim/`
  - See [nvim/README.md](./nvim/README.md) for more information.
- `python/`
  - Never `sudo pip`. Set up a python virtual environment.

Local dotfiles are read from `$LDOTDIR`.

- Put files `zshrc`, `bashrc`, `npmrc`, and `gitconfig` here
  and they will be automatically sourced near the end by the default scripts.
  (In zsh, `zshrc` is sourced before `mise activate` — the mise hook snapshots
  the environment when activation runs, so local env vars must already be set.)
  _No dots on the filenames (i.e. not `.zshrc`)._
  Bash still sources `bashrc` last.

### rc script source order

If you have node installed, the [dkosourced](./bin/dkosourced) command will show
you (not exhaustively) the order scripts get sourced. Without node `echo
$DKO_SOURCE` works.

For X apps (no terminal) the value may be:

```text
/etc/profile
.xprofile
  shell/vars
    shell/xdg
```

## Credits

> _Logo from [jglovier/dotfiles-logo]_

[Arch Linux wiki for XDG Base Directory Support]: https://wiki.archlinux.org/index.php/XDG_Base_Directory_support
[Debian DotFilesList]: https://wiki.debian.org/DotFilesList
[environ notes]: https://github.com/grawity/dotfiles/blob/master/.environ.notes
[grawity's notes]: https://github.com/grawity/dotfiles/blob/master/.dotfiles.notes
[jglovier/dotfiles-logo]: https://github.com/jglovier/dotfiles-logo
[mise]: https://github.com/jdx/mise
[screenshot]: https://raw.githubusercontent.com/davidosomething/dotfiles/meta/meta/terminal-potatosff.png
[/uses]: https://www.davidosomething.com/uses/
[XDG]: https://standards.freedesktop.org/basedir-spec/basedir-spec-latest.html
[Maple Mono]: https://github.com/subframe7536/maple-font
