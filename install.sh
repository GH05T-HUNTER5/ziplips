

termux()
{
    if ! command -v python >/dev/null 2>&1; then
        pkg install python -y
    fi
    if ! command -v zip >/dev/null 2>&1; then 
        pkg install zip -y
    fi
    if ! command -v ziplip >/dev/null 2>&1; then
        pip install click --break-system-packages
        pip install ziplip --break-system-packages
    fi 
    mkdir -p /data/data/com.termux/files/usr/ziplips/history
    mkdir -p /data/data/com.termux/files/usr/ziplips/passwords
    
}
