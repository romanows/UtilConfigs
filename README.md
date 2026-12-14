# Overview

Miscallaneous configuration files and fragments.

* [`.inputrc`](.inputrc) -- vi movement on the command-line (reload with `bind -f ~/.inputrc`)
* [`apt-install.sh`](apt-install.sh) -- run this to install some basic tools
* [`nvim.init.lua`](nvim.init.lua) -- `mkdir -p ~/.config/nvim && cp nvim.init.lua ~/.config/nvim/init.lua`
* [`.bashrc.additions`](.bashrc.additions) -- append to `~/.bashrc`
* [`i3.config.additions`](i3.config.additions) -- append to `~/.config/i3/config`
    * [`.xsession`] -- copy to `~` to automatically start with `i3`
    * See the "Slim login and i3" section below for more login config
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
