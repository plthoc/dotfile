function fish_greeting
    echo -ne '\x1b[38;5;16m'  # Set colour to primary
    echo ' ____    _    __   __    _    _   _ '
    echo '|  _ \  / \   \ \ / /   / \  | \ | |'
    echo '| |_) |/ _ \   \ V /   / _ \ |  \| |'
    echo '|  _ </ ___ \   | |   / ___ \| |\  |'
    echo '|_| \_\/_/   \_\  |_|  /_/   \_\_| \_|'
    set_color normal
    command -v fastfetch &> /dev/null && fastfetch --key-padding-left 5
end
