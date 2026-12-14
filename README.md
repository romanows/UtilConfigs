# Overview

Miscallaneous configuration files and fragments.

* [`.inputrc`](.inputrc) -- vi movement on the command-line (reload with `bind -f ~/.inputrc`)
* [`.bashrc.additions`](.bashrc.additions) -- append to `~/.bashrc`
* [`nvim.init.lua`](nvim.init.lua) -- `mkdir -p ~/.config/nvim && cp nvim.init.lua ~/.config/nvim/init.lua`
* [`i3.config.additions`](i3.config.additions) -- append to `~/.config/i3/config`
    * [`.xsession`] -- copy to `~` to automatically start with `i3`
* [`setup-git.sh`](setup-git.sh) -- configures git


# Slim login and i3
To default to a particular user and to i3 in the Slim login manager, change the
following in /etc/slim.conf:

```sh
default_user romanows
focus_password yes
```

(Setting `focus_password` starts the login process on the password field, which
unfortunately doesn't display the username that was selected.)
