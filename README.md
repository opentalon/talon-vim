# talon-vim

[Vim](https://www.vim.org/) / [Neovim](https://neovim.io/) plugin for
the [Talon](https://github.com/opentalon/talon-language) expert-system
rule language.

Provides:

- **Syntax highlighting** for every block type, clause, ML primitive,
  template interpolation, and reserved keyword in the Talon grammar.
- **File-type detection** for `*.talon` and `*.talon.test`.
- **Per-buffer settings** — 2-space indent, `//` comment string, `]]` /
  `[[` motions that jump between top-level blocks.
- **Brace-driven indent** matching Talon's C-style layout.

## Install

### Vundle

```vim
Plugin 'opentalon/talon-vim'
```

Then `:PluginInstall` from inside Vim.

### vim-plug

```vim
Plug 'opentalon/talon-vim'
```

Then `:PlugInstall`.

### Neovim native packages

```bash
git clone https://github.com/opentalon/talon-vim \
  ~/.local/share/nvim/site/pack/talon/start/talon-vim
```

### Pathogen

```bash
git clone https://github.com/opentalon/talon-vim ~/.vim/bundle/talon-vim
```

## Verify

Open any `.talon` file:

```bash
vim examples/insurance_claims.talon
```

You should see:

- `rule`, `detect`, `recommend` block headers coloured as keywords.
- String literals coloured, with `{item.name}` placeholders picking up
  a distinct template highlight.
- `//` comments dimmed.
- Pressing `]]` jumps to the next block header.

Run `:set filetype?` — should print `filetype=talon`. Run
`:set syntax?` — should print `syntax=talon`.

## Layout

```
talon-vim/
├── ftdetect/talon.vim     # *.talon → filetype=talon
├── syntax/talon.vim       # highlighting rules
├── ftplugin/talon.vim     # per-buffer settings + motions
└── indent/talon.vim       # brace-driven indent
```

## Staying in sync with the language

The keyword list mirrors
[`internal/lexer/lexer.go`](https://github.com/opentalon/talon-language/blob/master/internal/lexer/lexer.go)
in the language repo. When upstream adds a new keyword, mirror it into
`syntax/talon.vim` here — usually one line under the right category.

A future iteration may generate `syntax/talon.vim` directly from
`lexer.go` to avoid drift. Until then, the manual mirror is small and
infrequent — roughly one diff per merged language-feature PR.

## License

Apache 2.0 — matches [talon-language](https://github.com/opentalon/talon-language).
