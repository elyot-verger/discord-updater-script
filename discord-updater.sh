url=$( curl -s "https://discord.com/api/download?platform=linux&format=deb" | \grep -oP 'href="\K[^"]+' )
if [ -f "$HOME/.discord-version" ]; then
    url_act=$(cat ~/.discord-version)
    if [ $url_act != $url ]; then
        touch /tmp/discord.deb
        curl $url > /tmp/discord.deb
        sudo apt install /tmp/discord.deb
        echo $url > ~/.discord-version
    fi
else
    touch ~/.discord-version
    touch /tmp/discord.deb
    curl $url > /tmp/discord.deb
    sudo apt install /tmp/discord.deb
    echo $url > ~/.discord-version
fi
