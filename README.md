# tln-vim

[Vim](https://www.vim.org/) / [Neovim](https://neovim.io/) plugin for
the [Tln](https://github.com/opentalon/tln-language) expert-system
rule language.

Provides:

- **Syntax highlighting** for every block type, clause, ML primitive,
  template interpolation, and reserved keyword in the Tln grammar.
- **File-type detection** for `*.tln` and `*.tln.test`.
- **Per-buffer settings** — 2-space indent, `//` comment string, `]]` /
  `[[` motions that jump between top-level blocks.
- **Brace-driven indent** matching Tln's C-style layout.

## Install

### Vundle

```vim
Plugin 'opentalon/tln-vim'
```

Then `:PluginInstall` from inside Vim.

### vim-plug

```vim
Plug 'opentalon/tln-vim'
```

Then `:PlugInstall`.

### Neovim native packages

```bash
git clone https://github.com/opentalon/tln-vim \
  ~/.local/share/nvim/site/pack/tln/start/tln-vim
```

### Pathogen

```bash
git clone https://github.com/opentalon/tln-vim ~/.vim/bundle/tln-vim
```

## Verify

Open any `.tln` file:

```bash
vim examples/insurance_claims.tln
```

You should see:

- `rule`, `detect`, `recommend` block headers coloured as keywords.
- String literals coloured, with `{item.name}` placeholders picking up
  a distinct template highlight.
- `//` comments dimmed.
- Pressing `]]` jumps to the next block header.

Run `:set filetype?` — should print `filetype=tln`. Run
`:set syntax?` — should print `syntax=tln`.

## Layout

```
tln-vim/
├── ftdetect/tln.vim     # *.tln → filetype=tln
├── syntax/tln.vim       # highlighting rules
├── ftplugin/tln.vim     # per-buffer settings + motions
└── indent/tln.vim       # brace-driven indent
```

## Staying in sync with the language

The keyword list mirrors
[`internal/lexer/lexer.go`](https://github.com/opentalon/tln-language/blob/master/internal/lexer/lexer.go)
in the language repo. When upstream adds a new keyword, mirror it into
`syntax/tln.vim` here — usually one line under the right category.

A future iteration may generate `syntax/tln.vim` directly from
`lexer.go` to avoid drift. Until then, the manual mirror is small and
infrequent — roughly one diff per merged language-feature PR.

## License

Apache 2.0 — matches [tln-language](https://github.com/opentalon/tln-language).
