DESCRIPTION
===========
`vimdiff` all files that have changed between two commits.  Useful for code reviews.

INSTALL
=======
`make install` to put the executable in `$HOME/bin`, the [vim-fugitive] plugin in `$HOME/.vim/pack/plugins/start`, and diffing colorscheme in `$HOME/.vim/colors`.

Change where these are installed by setting these environment variables:

- `INSTALL_LOC`
- `VIM_COLOR_LOC`
- `VIM_PLUGINS_LOC`

USAGE
====
```
shadiff --help
```

to see usage statement.

TAB COMPLETION
==============

Add the line

    eval "$(shadiff --bashrc-amendments)"

to your `$HOME/.bashrc`


[vim-fugitive]: https://github.com/tpope/vim-fugitive
