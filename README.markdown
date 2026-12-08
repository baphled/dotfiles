# Introduction

Comprises of my current console setup and commonly used tools

For the most part, I've been using the same configuration setup for over a
decade. Since moving back to Linux, I've updated my knowledge of productivity
tools within the ecosystem.

In addition to all of this we've replaced vim with `neovim`. This is one of the
biggest changes to our [dotfiles](https://github.com/baphled/dotfiles), as it meant rebuilding our text editor from the
group up. Even though this is the case, we've managed to greatly improve our
editor to the extent that it is a large improvement from what we had previously.

Now that [ghostty](https://ghostty.org/) has been released, we've dumped kitty in favour of it. This
means that we've had to make some changes to our configuration files to
accommodate this. We've also made some changes to our `zsh` configuration to
make it more efficient and to make it easier to use.

We didn't like how opionated `kitty` was and it caused us a number of issues
when we were trying to use it. We've found that `ghostty` is a lot more
flexible and it's a lot easier to use.

The final change is swapping out `solarized` for `catppuccin`. This has been
replaced with vim, KDE and `zsh`. We have left `solarized` as an option but as it
stand, perhaps we've just been using `solarized` for so long, we're really liking
the `catppuccin` theme.

## Install

```sh
cd ~
git init
git remote add origin git@github.com:baphled/dotfiles.git
git fetch origin
git checkout -f -t origin/master   # -f replaces the skeleton .bashrc etc.
git submodule update --init --recursive
~/bin/dotfiles-deps --install shell tmux   # add desktop on a Hyprland machine
```

AI agent configs (pi, Claude Code, FlowState, opencode) are not part of these
dotfiles. They live in the private `baphled/dotagents` repo and are symlinked
into place by its `link.sh`.

## Dependencies

Every command these dotfiles call is listed in
[`packages/deps.tsv`](packages/deps.tsv), with the package that provides it and
what uses it. Packages come from Arch, chaotic-aur or the AUR.

| Tier | Needed for |
|---|---|
| `shell` | zsh starts cleanly: zinit, fzf, television, zoxide, eza, bat, fd, ugrep, pyenv |
| `tmux` | tmux, sesh and the television popups on prefix `T`, `f`, `F`, `g` |
| `desktop` | the Hyprland session: ashell, hypridle, hyprlock, awww, cliphist, screenshots |
| `extras` | optional previews, aliases and helpers |

```sh
~/bin/dotfiles-deps                  # report anything missing (exit 1 if so)
~/bin/dotfiles-deps shell tmux       # check some tiers only
~/bin/dotfiles-deps --install shell  # install the missing packages with paru
```

When a config starts calling a new command, add a line to `packages/deps.tsv`.
zinit, starship and the tmux plugin manager (TPM) install themselves on first
run, so they are not listed.

### Television

[Television](https://github.com/alexpasmantier/television) (`tv`) is the fuzzy
finder behind the tmux popups (prefix `T` sessions, `f` and `F` files, `g` git
branches) and the zsh widgets set up by `tv init zsh`. Its channels live in
`.config/television/cable`; the `files` and `sesh` channels need `fd`.

### Sesh

[Sesh](https://github.com/joshmedeski/sesh)

We've introduced this tool to help us manage our tmux sessions. We've been using
`tmux` for a long time now, and we've always found it a bit of a pain to manage
sessions. We've been using tmuxinator for a while now, but we've found that it
can lead to having a large number of sessions open at once. This is where `sesh`
comes in. It allows us to manage our sessions in a more efficient way. So we
want to explore this tool further and see if it can help us to manage our
sessions in a more efficient way.

### Zoxide

[Zoxide](https://github.com/ajeetdsouza/zoxide)

We've tried to use autojump in the past, but we've found that it's not as
efficient as we'd like it to be. We've heard good things about `zoxide` and we
want to give it a try. Zoxide is a faster way to navigate your filesystem. It
remembers the directories you use most frequently and allows you to jump to
them quickly in a more efficient way. We're hoping that this will help us to
navigate our filesystem in a more efficient way.

We've also integrated it with sesh, tmux and fzf to make it easier to navigate
our filesystem.

### btop

![btop](https://github.com/baphled/dotfiles/assets/37376/9041565a-e5a2-44cd-815c-ed105c321f7f)

`htop` has served us well but `btop` is it's natural successor. Not only is it
more aesthetically pleasing but it provides us with a wealth of information
relating to the state of the machine we're working on.

It supports a large number of systems, so we can have it running on pretty much
anything and it's real-time information have proven invaluable to us in our day
to day work.

https://clementtsang.github.io/bottom/nightly/usage/general-usage/

### Neovim

![neovim](https://github.com/baphled/dotfiles/assets/37376/3d111efb-7440-4dcf-8977-ad739a797a5a)

We've been using `vim` for decades now, and using anything else seemed like a
complete was of time. That is until we recently spent time exploring `neovim`.
When we checked it out a number of years ago, we didn't see the point in
migrating yet, but since then there has been a large number of changes to the
ecosystem that made it impossible not to make the jump.

We've totally overhauled our vim setup, to work exclusively with `neovim` and we
don't think we'll be looking back. Vim proved to make a massive impact on our
day to day work, but `neovim` makes these improvements seem trivial.

We've extended it to the point of have an extremely advanced Personal
Development Environment (PDE) as well as improving the look and feel of our
editor as a whole.

This has not only greatly improved our workflow but it's also made it a lot more
visually stimulating to work within.

### fzf

![fzf](https://github.com/baphled/dotfiles/assets/37376/44727029-1f1a-4659-a453-5fc2da98506f)

We've also adopted `fzf` for fuzzy finding and integrated it into both `zsh`,
`tmux` and `neovim`. This way we're able to quickly find things without our system
in a uniform way.

### eza

![eza](https://github.com/baphled/dotfiles/assets/37376/635eee61-72fa-4848-be28-2b43c5c76e62)

We use this as a replacement for `ls`. Mostly, this is used for previews within
`fzf` but we also use it to display colourised information for files within our
system.

### ripgrep

`find` is classically fine for find files within a system but `ripgrep` is quite
a bit quicker, which is important when we're working with directories that have
a large amount of contents. It's also important to be able to generate fuzzy
finder results as quickly as possible, and this is were `ripgrep` truly shines.

### fastfetch

![fastfetch](https://github.com/baphled/dotfiles/assets/37376/ce6b936c-ff9d-4c73-84ab-c1b7425c0649)

I've always want to enhance how my terminal looks. For this we've introduced
`fastfetch` to display information about the machine we're working on. We've
further enhanced this by providing a script that picks a random image and
renders it dependant on the terminal/emulator we're using. This keeps our
terminal as consistent as possible whilst providing our own look and feel to it.

## Development

```sh
git clone git@github.com:baphled/dotfiles.git
npm install
```

## What's included

* Custom aliases to help me to get into projects
* Colourised git output
* Customised commands (see bin directory for more information)
* Customised Vim settings (my own concoction)
