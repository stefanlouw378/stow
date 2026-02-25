Run `stow <program-name>` to sync settings for a program.

For vim: First run `git submodule update --init` inside the stow directory, then
run `nvim +PluginInstall +qall` to install plugins after cloning.

**NB**: Be careful when moving stow directory, all symlinks will be broken and
will need to be manually removed.
