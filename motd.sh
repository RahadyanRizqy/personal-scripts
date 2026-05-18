#!/bin/bash

# ========= COLORS =========
RED='\033[1;31m'
GREEN='\033[1;32m'
CYAN='\033[1;36m'
BLUE='\033[1;34m'
MAGENTA='\033[1;35m'
WHITE='\033[1;37m'
YELLOW='\033[1;33m'
NC='\033[0m'

# ========= SYSTEM INFO =========
HOST=$(hostname)
OS=$(source /etc/os-release && echo "$PRETTY_NAME")
CPU=$(awk -F: '/model name/ {print $2; exit}' /proc/cpuinfo | sed 's/^ //')
CORES=$(nproc)

RAM=$(free -h | awk '/Mem:/ {print $3 " / " $2}')
DISK=$(df -h / | awk 'NR==2 {print $3 " / " $2 " (" $5 ")"}')

UPTIME=$(uptime -p | sed 's/up //')

IPS=$(hostname -I)

LASTLOGIN=$(last -a | head -n 1 | awk '{
for(i=1;i<=NF;i++){
printf $i " "
}
}')

DATE=$(date "+%A, %d %B %Y %H:%M:%S")

clear

# ========= HEADER =========
echo -e "${CYAN}"
echo '██████╗ ██╗███████╗███╗   ██╗███████╗████████╗'
echo '██╔══██╗██║╚══███╔╝████╗  ██║██╔════╝╚══██╔══╝'
echo '██████╔╝██║  ███╔╝ ██╔██╗ ██║█████╗     ██║   '
echo '██╔══██╗██║ ███╔╝  ██║╚██╗██║██╔══╝     ██║   '
echo '██║  ██║██║███████╗██║ ╚████║███████╗   ██║   '
echo '╚═╝  ╚═╝╚═╝╚══════╝╚═╝  ╚═══╝╚══════╝   ╚═╝   '
echo -e "${NC}"
echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e " ${WHITE}R I Z N E T   H O M E L A B${NC}"
echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"

# ========= INFO =========
echo -e "${GREEN}󰌢 System      ${NC}: ${WHITE}$OS"
echo -e "${GREEN}󰻠 CPU         ${NC}: ${WHITE}$CPU ($CORES Cores)${NC}"
echo -e "${GREEN}󰍛 Memory      ${NC}: ${WHITE}$RAM${NC}"
echo -e "${GREEN}󰋊 Disk Root   ${NC}: ${WHITE}$DISK${NC}"
echo -e "${GREEN}󰖟 Uptime      ${NC}: ${WHITE}$UPTIME${NC}"

echo
echo -e "${BLUE}󰩟 IP Address:${NC}"

COUNT=0
for ip in $IPS; do
    if [ $COUNT -lt 3 ]; then
        echo -e "   ${CYAN}•${NC} $ip"
    fi
    COUNT=$((COUNT+1))
done

echo
echo -e "${YELLOW}󰱼 Last Login:${NC}"
echo -e "   ${WHITE}$LASTLOGIN${NC}"

echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"
echo -e "${CYAN}$DATE${NC}"
echo -e "${MAGENTA}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${NC}"