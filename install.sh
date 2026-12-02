#!/usr/bin/env bash

# MIT License
# Copyright (c) 2024 GH05T HUNTER5 

red="$(printf '\033[31m')"  
green="$(printf '\033[32m')" 
white="$(printf '\033[37m')"

reset_color() {
	tput sgr0   
	tput op     
	return
}

exit_on_signal_SIGINT() {
	{ printf "\n\n%s\n\n" "${red}[${white}!${red}]${red} Program Interrupted." 2>&1; reset_color; }
	exit 0
}

exit_on_signal_SIGTERM() {
	{ printf "\n\n%s\n\n" "${red}[${white}!${red}]${red} Program Terminated." 2>&1; reset_color; }
	exit 0
}

trap exit_on_signal_SIGINT SIGINT
trap exit_on_signal_SIGTERM SIGTERM

ziplip_verify()
{
    if ! command -v ziplip >/dev/null 2>&1; then
        echo -e "${white} [${red}!${white}] ${red}Failed to install Ziplip. Please install Python manually first, then run : ${green}pip install ziplip${white}"
        exit
    fi
    echo -e "${white} [${green}+${white}] ${green}Installation completed successfully!${white}"
}

termux()
{
    if ! command -v python >/dev/null 2>&1; then
        pkg install python -y || return 1
    fi
    if ! command -v zip >/dev/null 2>&1; then 
        pkg install zip -y || return 1
    fi
    if ! command -v ziplip >/dev/null 2>&1; then
        pip install click --break-system-packages || return 1
        pip install ziplip --break-system-packages || return 1
    fi 
    if [[ ! -d .passwords ]]; then 
        echo -e "${white} [${red}!${white}] ${red}Password directory not found."
        return 1
    else 
        mkdir -p "$PREFIX/ziplips/passwords"
        mkdir -p "$PREFIX/ziplips/history"
        cp -r .passwords/. "$PREFIX/ziplips/passwords/" || return 1
    fi 
    if [[ ! -f asset/termux/ziplips ]]; then 
        echo -e "${white} [${red}!${white}] ${red}Ziplips executable not found."
        return 1
    else 
        cp asset/termux/ziplips "$PREFIX/bin/ziplips" || return 1
        chmod +x "$PREFIX/bin/ziplips" || return 1
        if [[ -x "$PREFIX/bin/ziplips" ]]; then 
            echo -e "${white} [${green}+${white}] ${green}Termux installation completed successfully!"
        else 
            echo -e "${white}[${red}!${white}] ${red}Installation verification failed."
            return 1
        fi 
    fi 
}

kali() 
{
	if ! command -v python3 >/dev/null 2>&1 || ! command -v zip >/dev/null 2>&1 || ! command -v ziplip >/dev/null 2>&1; then 
        if command -v apt >/dev/null 2>&1; then
            sudo apt install python3 python3-pip zip -y || return 1
        elif command -v apt-get >/dev/null 2>&1; then
            sudo apt-get install python3 python3-pip zip -y || return 1
        elif command -v pacman >/dev/null 2>&1; then
            sudo pacman -S python python-pip zip --noconfirm || return 1
        elif command -v dnf >/dev/null 2>&1; then
            sudo dnf install python3 python3-pip -y || return 1
        elif command -v yum >/dev/null 2>&1; then
            sudo yum install python3 python3-pip -y || return 1
        fi 
        if ! command -v ziplip >/dev/null 2>&1; then
            pip install ziplip --break-system-packages
            pip install click --break-system-packages
            echo 'export PATH="$PATH:/usr/local/bin"' >> ~/.bashrc
            source ~/.bashrc
        fi 
    fi   
    mkdir -p /usr/local/ziplips/history
    mkdir -p /usr/local/ziplips/passwords
}

system()
{
    echo -e "${white} [${green}+${white}] ${green}Checking installation and verifying system, please wait...${white}"
    if [[ -n "$PREFIX" && "$PREFIX" == *com.termux* ]]; then
        termux
    else
        kali
    fi 
    ziplip_verify
}

system
