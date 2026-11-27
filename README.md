# vim-markdown-unwrap

Unwrap hard-wrapped Markdown prose in a Vim buffer.

The lines go through
[`unwrap-markdown-prose-rs`](https://crates.io/crates/markdown-prose-hooks),
which joins soft wraps and leaves fences, tables, lists, front matter and other
structural lines alone. Its "-: removed N manual line break(s)" note is not
written into the buffer. A real failure is shown, and the text is put back.

Written by Grok 4.7 through OpenCode.  Reviewed for copyright, and edited by
Matthew Brett.

## Requirements

Vim 8 or Neovim, and the unwrapper on `$PATH`:

```sh
cargo install markdown-prose-hooks
```

## Install

### pathogen

```sh
cd ~/.vim/bundle
git clone https://github.com/matthew-brett/vim-markdown-unwrap.git
```

`pathogen#helptags()` picks up the help. Otherwise run `:helptags ~/.vim/bundle/vim-markdown-unwrap/doc`.

A local checkout works the same way:

```sh
ln -s ~/dev_trees/vim-markdown-unwrap ~/.vim/bundle/vim-markdown-unwrap
```

### vim-plug

```vim
Plug 'matthew-brett/vim-markdown-unwrap'
```

### Vim packages

```sh
mkdir -p ~/.vim/pack/plugins/start
git clone https://github.com/matthew-brett/vim-markdown-unwrap.git \
  ~/.vim/pack/plugins/start/vim-markdown-unwrap
```

Then `:helptags ALL`.

## Use

```vim
:MarkdownUnwrap              " whole buffer
:10,20MarkdownUnwrap         " a range
:'<,'>MarkdownUnwrap         " visual selection
:call MarkdownUnwrap()       " whole buffer; parentheses are required
```

Nothing is mapped by default. To keep the old `<leader>ll` binding:

```vim
nmap <leader>ll <Plug>(markdown-unwrap)
xmap <leader>ll <Plug>(markdown-unwrap)
```

`:help markdown-unwrap` has the same commands.

## Configuration

```vim
let g:markdown_unwrap_executable = 'unwrap-markdown-prose-rs'
```

The plugin always appends `-`, so the program reads the range on stdin. Point this at another implementation, such as `unwrap-markdown-prose-py`, if that is the binary on `$PATH`.

## License

BSD-2-clause. See [LICENSE](LICENSE).
