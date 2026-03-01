#!/bin/bash
# ============================================
# PORT SCANNER TOOL - BASH VERSION
# ============================================
# Developer: Md. Mainul Islam
# Owner: MAINUL - X
# GitHub: M41NUL
# WhatsApp: +8801308850528
# ============================================

# Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
MAGENTA='\033[0;35m'
WHITE='\033[1;37m'
NC='\033[0m'
BOLD='\033[1m'

# Common ports and their services
declare -A common_ports=(
    [20]="FTP-Data"
    [21]="FTP"
    [22]="SSH"
    [23]="Telnet"
    [25]="SMTP"
    [53]="DNS"
    [80]="HTTP"
    [110]="POP3"
    [111]="RPC"
    [135]="RPC"
    [139]="NetBIOS"
    [143]="IMAP"
    [443]="HTTPS"
    [445]="SMB"
    [993]="IMAPS"
    [995]="POP3S"
    [1723]="PPTP"
    [3306]="MySQL"
    [3389]="RDP"
    [5432]="PostgreSQL"
    [5900]="VNC"
    [6379]="Redis"
    [8080]="HTTP-Alt"
    [8443]="HTTPS-Alt"
    [27017]="MongoDB"
)

# Function to scan single port
scan_port() {
    local host=$1
    local port=$2
    local timeout=1
    
    # Try to connect to port
    timeout $timeout bash -c "echo >/dev/tcp/$host/$port" 2>/dev/null
    
    if [ $? -eq 0 ]; then
        service=${common_ports[$port]:-"Unknown"}
        echo -e "${GREEN}✓${NC} Port ${CYAN}$port${NC} is ${GREEN}OPEN${NC} - ${YELLOW}$service${NC}"
        return 0
    else
        return 1
    fi
}

# Function to scan port range
scan_port_range() {
    local host=$1
    local start_port=$2
    local end_port=$3
    local open_ports=()
    
    echo -e "\n${YELLOW}Scanning $host from port $start_port to $end_port...${NC}"
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
    
    for ((port=$start_port; port<=$end_port; port++)); do
        # Show progress
        printf "\r${CYAN}Scanning port: %-5d${NC}" $port
        
        if scan_port $host $port >/dev/null 2>&1; then
            open_ports+=($port)
            service=${common_ports[$port]:-"Unknown"}
            echo -e "\n${GREEN}✓ Port $port OPEN - $service${NC}"
        fi
    done
    
    printf "\n${BLUE}════════════════════════════════════════════════════════════${NC}\n"
    
    # Summary
    echo -e "\n${GREEN}Scan Complete!${NC}"
    echo -e "${YELLOW}Total open ports found: ${#open_ports[@]}${NC}"
    
    if [ ${#open_ports[@]} -gt 0 ]; then
        echo -e "\n${CYAN}Open Ports List:${NC}"
        for port in "${open_ports[@]}"; do
            service=${common_ports[$port]:-"Unknown"}
            echo -e "  ${GREEN}►${NC} Port ${CYAN}$port${NC} - ${YELLOW}$service${NC}"
        done
    fi
}

# Function to scan common ports
scan_common_ports() {
    local host=$1
    local open_ports=()
    
    echo -e "\n${YELLOW}Scanning common ports on $host...${NC}"
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
    
    # Sort ports numerically
    for port in $(echo "${!common_ports[@]}" | tr ' ' '\n' | sort -n); do
        service=${common_ports[$port]}
        
        printf "${CYAN}Testing port %-5s - %-15s...${NC}" "$port" "$service"
        
        if scan_port $host $port >/dev/null 2>&1; then
            echo -e "${GREEN} OPEN${NC}"
            open_ports+=($port)
        else
            echo -e "${RED} CLOSED${NC}"
        fi
    done
    
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
    
    # Summary
    echo -e "\n${GREEN}Scan Complete!${NC}"
    echo -e "${YELLOW}Open common ports: ${#open_ports[@]}${NC}"
    
    if [ ${#open_ports[@]} -gt 0 ]; then
        echo -e "\n${CYAN}Open Ports:${NC}"
        for port in "${open_ports[@]}"; do
            service=${common_ports[$port]}
            echo -e "  ${GREEN}►${NC} Port ${CYAN}$port${NC} - ${YELLOW}$service${NC}"
        done
    fi
}

# Function to quick scan (top 20 ports)
quick_scan() {
    local host=$1
    local top_ports=(21 22 23 25 53 80 110 135 139 143 443 445 993 995 3306 3389 5432 5900 6379 8080)
    
    echo -e "\n${YELLOW}Quick scanning $host (top 20 ports)...${NC}"
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
    
    for port in "${top_ports[@]}"; do
        service=${common_ports[$port]:-"Unknown"}
        
        printf "${CYAN}Testing port %-5s - %-15s...${NC}" "$port" "$service"
        
        if scan_port $host $port >/dev/null 2>&1; then
            echo -e "${GREEN} OPEN${NC}"
        else
            echo -e "${RED} CLOSED${NC}"
        fi
    done
    
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
}

# Function to scan with service detection
scan_with_service() {
    local host=$1
    local port=$2
    
    if scan_port $host $port >/dev/null 2>&1; then
        service=${common_ports[$port]:-"Unknown"}
        echo -e "\n${GREEN}Port $port is OPEN${NC}"
        echo -e "${CYAN}Service: $service${NC}"
        
        # Try to get banner
        echo -e "${YELLOW}Attempting banner grab...${NC}"
        banner=$(timeout 2 bash -c "echo '' >/dev/tcp/$host/$port && echo 'Connected'" 2>&1)
        if [ ! -z "$banner" ]; then
            echo -e "${MAGENTA}Banner: $banner${NC}"
        fi
    else
        echo -e "${RED}Port $port is CLOSED${NC}"
    fi
}

# Function to scan subnet
scan_subnet() {
    local subnet=$1
    local port=$2
    
    echo -e "\n${YELLOW}Scanning subnet $subnet for port $port...${NC}"
    echo -e "${BLUE}════════════════════════════════════════════════════════════${NC}"
    
    # Generate IPs in subnet
    base_ip=$(echo $subnet | cut -d'.' -f1-3)
    
    for i in {1..254}; do
        ip="$base_ip.$i"
        printf "\r${CYAN}Testing $ip...${NC}"
        
        if scan_port $ip $port >/dev/null 2>&1; then
            echo -e "\n${GREEN}✓ $ip has port $port OPEN${NC}"
        fi
    done
    
    echo -e "\n${BLUE}════════════════════════════════════════════════════════════${NC}"
}

# Function to save results
save_results() {
    local host=$1
    local results_file="scan_${host}_$(date +%Y%m%d_%H%M%S).txt"
    
    {
        echo "Port Scan Results for $host"
        echo "Date: $(date)"
        echo "================================="
        echo ""
        
        for port in $(echo "${!common_ports[@]}" | tr ' ' '\n' | sort -n); do
            if scan_port $host $port >/dev/null 2>&1; then
                service=${common_ports[$port]}
                echo "Port $port: OPEN - $service"
            fi
        done
    } > "$results_file"
    
    echo -e "${GREEN}Results saved to: $results_file${NC}"
}

# Main menu
while true; do
    clear
    echo -e "${CYAN}${BOLD}"
    echo "╔══════════════════════════════════════════════════════════╗"
    echo "║                 PORT SCANNER TOOL                        ║"
    echo "║                     by MAINUL - X                        ║"
    echo "╚══════════════════════════════════════════════════════════╝"
    echo -e "${NC}"
    echo -e "${YELLOW}Developer: Md. Mainul Islam${NC}"
    echo -e "${YELLOW}Contact: +8801308850528${NC}"
    echo -e "${YELLOW}GitHub: M41NUL${NC}"
    echo ""
    
    echo -e "${BLUE}${BOLD}════════════════════════════════════════════════════════════${NC}"
    echo -e "${GREEN}1.${NC} Quick Scan (Top 20 Ports)"
    echo -e "${GREEN}2.${NC} Scan Common Ports (Well-known ports)"
    echo -e "${GREEN}3.${NC} Scan Port Range"
    echo -e "${GREEN}4.${NC} Scan Single Port with Service Detection"
    echo -e "${GREEN}5.${NC} Scan Subnet for Specific Port"
    echo -e "${GREEN}6.${NC} Save Results to File"
    echo -e "${GREEN}7.${NC} Show Common Ports List"
    echo -e "${RED}0.${NC} Exit"
    echo -e "${BLUE}${BOLD}════════════════════════════════════════════════════════════${NC}"
    
    read -p $'\e[32mEnter option: \e[0m' option
    
    case $option in
        1)
            echo ""
            read -p $'\e[33mEnter target IP or hostname (e.g., google.com): \e[0m' target
            quick_scan "$target"
            ;;
            
        2)
            echo ""
            read -p $'\e[33mEnter target IP or hostname: \e[0m' target
            scan_common_ports "$target"
            ;;
            
        3)
            echo ""
            read -p $'\e[33mEnter target IP or hostname: \e[0m' target
            read -p $'\e[33mEnter start port (e.g., 1): \e[0m' start
            read -p $'\e[33mEnter end port (e.g., 1000): \e[0m' end
            scan_port_range "$target" $start $end
            ;;
            
        4)
            echo ""
            read -p $'\e[33mEnter target IP or hostname: \e[0m' target
            read -p $'\e[33mEnter port number: \e[0m' port
            scan_with_service "$target" $port
            ;;
            
        5)
            echo ""
            read -p $'\e[33mEnter subnet (e.g., 192.168.1): \e[0m' subnet
            read -p $'\e[33mEnter port number: \e[0m' port
            scan_subnet "$subnet" $port
            ;;
            
        6)
            echo ""
            read -p $'\e[33mEnter target IP or hostname: \e[0m' target
            save_results "$target"
            ;;
            
        7)
            echo -e "\n${CYAN}Common Ports List:${NC}"
            echo -e "${BLUE}════════════════════════════════════════════${NC}"
            echo -e "${YELLOW}Port    Service${NC}"
            echo -e "${BLUE}────────────────────────────────────────${NC}"
            
            # Sort and display ports
            for port in $(echo "${!common_ports[@]}" | tr ' ' '\n' | sort -n); do
                service=${common_ports[$port]}
                printf "${GREEN}%-8s${NC} ${CYAN}%s${NC}\n" "$port" "$service"
            done
            echo -e "${BLUE}════════════════════════════════════════════${NC}"
            ;;
            
        0)
            echo ""
            echo -e "${GREEN}Thank you for using Port Scanner Tool!${NC}"
            echo -e "${CYAN}Developer: Md. Mainul Islam (MAINUL - X)${NC}"
            echo -e "${CYAN}GitHub: M41NUL | WhatsApp: +8801308850528${NC}"
            break
            ;;
            
        *)
            echo -e "${RED}Invalid option!${NC}"
            ;;
    esac
    
    echo ""
    read -p "Press Enter to continue..."
done
