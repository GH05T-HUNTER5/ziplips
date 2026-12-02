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
        exit 1
    fi
    echo -e "${white} [${green}+${white}] ${green}Installation completed successfully!${white}"
}

root_user()
{
    if [ $(id -u) -ne 0 ]; then
	    echo -e "${white} [${red}+${white}] ${red}This script must be ran as root"
	    exit 1
    fi 
}

download_password()
{
    mkdir -p .passwords || return 1
    if [[ ! -f .passwords/rockyou_1.txt || ! -f .passwords/rockyou_2.txt ]]; then
        echo -e "${white} [${green}+${white}] ${green}Downloading password lists..."
        sleep 2
        wget -O .passwords/rockyou_1.txt \
            "https://github.com/josuamarcelc/common-password-list/raw/refs/heads/main/rockyou.txt/rockyou_1.txt" || return 1

        wget -O .passwords/rockyou_2.txt \
            "https://github.com/josuamarcelc/common-password-list/raw/refs/heads/main/rockyou.txt/rockyou_2.txt" || return 1

        echo -e "${white} [${green}+${white}] ${green}Password lists downloaded successfully!"
        sleep 2
    fi 
}

termux()
{
    if ! command -v python >/dev/null 2>&1; then
        pkg install python -y || return 1
    fi
    if ! command -v wget >/dev/null 2>&1; then
        pkg install wget -y || return 1
    fi
    if ! command -v zip >/dev/null 2>&1; then 
        pkg install zip -y || return 1
    fi
    if ! command -v ziplip >/dev/null 2>&1; then
        pip install click --break-system-packages || return 1
        pip install ziplip --break-system-packages || return 1
    fi 
    download_password
    if [[ ! -d .passwords ]]; then 
        echo -e "${white} [${red}!${white}] ${red}Password directory not found."
        exit 1
    else 
        mkdir -p "$PREFIX/ziplips/passwords"
        mkdir -p "$PREFIX/ziplips/history"
        cp -r .passwords/. "$PREFIX/ziplips/passwords/" || return 1
    fi 
    if [[ ! -f asset/termux/ziplips ]]; then 
        echo -e "${white} [${red}!${white}] ${red}Ziplips executable not found."
        exit 1
    else 
        cp asset/termux/ziplips "$PREFIX/bin/ziplips" || return 1
        chmod +x "$PREFIX/bin/ziplips" || return 1
        if [[ -x "$PREFIX/bin/ziplips" ]]; then 
            echo -e "${white} [${green}+${white}] ${green}Termux installation completed successfully!"
        else 
            echo -e "${white}[${red}!${white}] ${red}Installation verification failed."
            exit 1
        fi 
    fi 
}

kali() 
{
	if ! command -v python3 >/dev/null 2>&1 || ! command -v wget >/dev/null 2>&1 || ! command -v zip >/dev/null 2>&1 || ! command -v ziplip >/dev/null 2>&1; then 
        if command -v apt >/dev/null 2>&1; then
            sudo apt install python3 python3-pip zip wget -y || return 1
        elif command -v apt-get >/dev/null 2>&1; then
            sudo apt-get install python3 python3-pip zip wget -y || return 1
        elif command -v pacman >/dev/null 2>&1; then
            sudo pacman -S python python-pip zip wget --noconfirm || return 1
        elif command -v dnf >/dev/null 2>&1; then
            sudo dnf install python3 python3-pip wget -y || return 1
        elif command -v yum >/dev/null 2>&1; then
            sudo yum install python3 python3-pip wget -y || return 1
        fi 
        if ! command -v ziplip >/dev/null 2>&1; then
            pip install ziplip --break-system-packages
            pip install click --break-system-packages
            echo 'export PATH="$PATH:/usr/local/bin"' >> ~/.bashrc
            source ~/.bashrc
        fi 
    fi 
    download_password 
    if [[ ! -d .passwords ]]; then 
        echo -e "${white} [${red}!${white}] ${red}Password directory not found."
        exit 1
    else 
        mkdir -p "/usr/local/ziplips/passwords"
        mkdir -p "/usr/local/ziplips/history"
        cp -r .passwords/. "/usr/local/ziplips/passwords/" || return 1
    fi 
    if [[ ! -f asset/kali/ziplips ]]; then 
        echo -e "${white} [${red}!${white}] ${red}Ziplips executable not found."
        exit 1
    else 
        cp asset/kali/ziplips "/usr/local/bin/ziplips" || return 1
        chmod +x "/usr/local/bin/ziplips" || return 1
        if [[ -x "/usr/local/bin/ziplips" ]]; then 
            echo -e "${white} [${green}+${white}] ${green}Linux installation completed successfully!"
        else 
            echo -e "${white}[${red}!${white}] ${red}Installation verification failed."
            exit 1
        fi 
    fi  
}

system()
{
    echo -e "${white} [${green}+${white}] ${green}Checking installation and verifying system, please wait...${white}"
    if [[ -n "$PREFIX" && "$PREFIX" == *com.termux* ]]; then
        termux
    else
        root_user
        kali
    fi 
    ziplip_verify
}

system
