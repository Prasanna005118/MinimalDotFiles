source /usr/share/cachyos-fish-config/cachyos-config.fish
set -gx XDG_CACHE_HOME $HOME/.cache
# overwrite greeting
# potentially disabling fastfetch
#function fish_greeting
#    # smth smth
#end
set -g fish_greeting
eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv fish)"
set -gx ANDROID_HOME ~/Android/Sdk
set -gx PATH $PATH $ANDROID_HOME/platform-tools $ANDROID_HOME/tools
