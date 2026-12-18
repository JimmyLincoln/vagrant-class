#!/bin/bash

set -u

SSH_USER=""
SSH_KEY=""
SSH_OPTS="-p 2222 -o BatchMode=yes -o ConnectTimeout=10 -o StrictHostKeyChecking=accept-new"
LOG_FILE="deployment_$(date +%Y%m%d_%H%M%S).log"

GREEN="\033[0;32m"
RED="\033[0;31m"
YELLOW="\033[1;33m"
NC="\033[0m"

usage() {
    echo "Usage: $0 -u <ssh_user> [-k <ssh_key_path>] <server1> [server2 ... serverN]"
    exit 1
}

log_msg() {
    local level="$1"
    local message="$2"
    local timestamp
    timestamp=$(date +"%Y-%m-%d %H:%M:%S")
    echo -e "${timestamp} [${level}] ${message}" | tee -a "$LOG_FILE"
}

check_ssh_connection() {
    local server="$1"
    local key_flag=""
    [[ -n "$SSH_KEY" ]] && key_flag="-i $SSH_KEY"

    if ! ssh $SSH_OPTS $key_flag "${SSH_USER}@${server}" "exit 0" 2>>"$LOG_FILE"; then
        log_msg "ERROR" "${RED}Cannot connect to ${server}. Check SSH keys, username, network, or firewall.${NC}"
        return 1
    fi
    return 0
}

configure_server() {
    local server="$1"
    local key_flag=""
    [[ -n "$SSH_KEY" ]] && key_flag="-i $SSH_KEY"

    log_msg "INFO" "Starting configuration on ${YELLOW}${server}${NC}..."

    ssh $SSH_OPTS $key_flag "${SSH_USER}@${server}" 'bash -s' <<'EOF' >>"$LOG_FILE" 2>&1
        set -e
        export DEBIAN_FRONTEND=noninteractive

        if ! sudo -n true 2>/dev/null; then
            echo "ERROR: Remote user requires passwordless sudo privileges." >&2
            exit 10
        fi

        echo "Updating system packages..."
        sudo apt-get update -y
        sudo apt-get upgrade -y

        echo "Installing Nginx..."
        sudo apt-get install -y nginx
        sudo systemctl enable nginx
        sudo systemctl start nginx

        echo "Installing Apache2..."
        sudo apt-get install -y apache2 || true

        if [ -f /etc/apache2/ports.conf ]; then
            sudo sed -i 's/^Listen 80$/Listen 8080/' /etc/apache2/ports.conf
            sudo sed -i 's/<VirtualHost \*:80>/<VirtualHost *:8080>/' /etc/apache2/sites-available/000-default.conf
        fi

        sudo systemctl enable apache2
        sudo systemctl restart apache2
        sudo systemctl is-active --quiet nginx
        sudo systemctl is-active --quiet apache2

        echo "Nginx (port 80) and Apache2 (port 8080) are active."
EOF

    local status=$?
    if [[ $status -eq 0 ]]; then
        log_msg "SUCCESS" "${GREEN}${server} updated and configured successfully.${NC}"
        return 0
    elif [[ $status -eq 10 ]]; then
        log_msg "ERROR" "${RED}${server} failed: User '${SSH_USER}' needs passwordless sudo access.${NC}"
        return 1
    else
        log_msg "ERROR" "${RED}${server} failed during update/installation (exit code ${status}). Check ${LOG_FILE}.${NC}"
        return 1
    fi
}

while getopts ":u:k:h" opt; do
    case "$opt" in
        u) SSH_USER="$OPTARG" ;;
        k) SSH_KEY="$OPTARG" ;;
        h) usage ;;
        *) log_msg "ERROR" "Invalid option: -$OPTARG"; usage ;;
    esac
done
shift $((OPTIND - 1))

[[ -z "$SSH_USER" ]] && { log_msg "ERROR" "SSH username (-u) is required."; usage; }
[[ -n "$SSH_KEY" && ! -f "$SSH_KEY" ]] && { log_msg "ERROR" "SSH key file not found at: $SSH_KEY"; exit 1; }
[[ $# -eq 0 ]] && { log_msg "ERROR" "Please provide at least one server IP address or hostname."; usage; }

SERVERS=("$@")
TOTAL=${#SERVERS[@]}
SUCCEEDED=0
FAILED=0
FAILED_LIST=()

log_msg "INFO" "Deployment started for ${TOTAL} server(s). Log file: ${LOG_FILE}"

for server in "${SERVERS[@]}"; do
    if check_ssh_connection "$server" && configure_server "$server"; then
        ((SUCCEEDED++))
    else
        ((FAILED++))
        FAILED_LIST+=("$server")
    fi
done

echo ""
log_msg "INFO" "================ DEPLOYMENT SUMMARY ================"
log_msg "INFO" "Total Servers: ${TOTAL} | ${GREEN}Succeeded: ${SUCCEEDED}${NC} | ${RED}Failed: ${FAILED}${NC}"
if [[ $FAILED -gt 0 ]]; then
    log_msg "WARN" "Failed Servers: ${FAILED_LIST[*]}"
    exit 1
fi
exit 0
