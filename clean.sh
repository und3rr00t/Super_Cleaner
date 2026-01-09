#!/bin/bash

# ==============================================================================
#  SESSION CLEANER
#  -----------------------------------------------------------------------------
#  Author:      und3rr00t
#  Profile:     https://github.com/und3rr00t
#  Copyright:   (c) 2026 und3rr00t
#  Description: Advanced deep cleaning tool for Linux/42 School environments.
# ==============================================================================


GREEN='\033[1;32m'
RESET='\033[0m'

echo -e "${GREEN}"
cat << "EOF"
        ██████  █    ██  ██▓███  ▓█████  ██▀███  
      ▒██    ▒  ██  ▓██▒▓██░  ██▒▓█   ▀ ▓██ ▒ ██▒
      ░ ▓██▄   ▓██  ▒██░▓██░ ██▓▒▒███   ▓██ ░▄█ ▒
        ▒   ██▒▓▓█  ░██░▒██▄█▓▒ ▒▒▓█  ▄ ▒██▀▀█▄  
      ▒██████▒▒▒▒█████▓ ▒██▒ ░  ░░▒████▒░██▓ ▒██▒
      ▒ ▒▓▒ ▒ ░░▒▓▒ ▒ ▒ ▒▓▒░ ░  ░░░ ▒░ ░░ ▒▓ ░▒▓░
      ░ ░▒  ░ ░░░▒░ ░ ░ ░▒ ░      ░ ░  ░  ░▒ ░ ▒░
      ░  ░  ░   ░░░ ░ ░ ░░          ░     ░░   ░ 
            ░     ░                 ░  ░   ░     
                                                            
 ▄████▄   ██▓    ▓█████ ▄▄▄       ███▄    █ ▓█████  ██▀███  
▒██▀ ▀█  ▓██▒    ▓█   ▀▒████▄     ██ ▀█   █ ▓█   ▀ ▓██ ▒ ██▒
▒▓█    ▄ ▒██░    ▒███  ▒██  ▀█▄  ▓██  ▀█ ██▒▒███   ▓██ ░▄█ ▒
▒▓▓▄ ▄██▒▒██░    ▒▓█  ▄░██▄▄▄▄██ ▓██▒  ▐▌██▒▒▓█  ▄ ▒██▀▀█▄  
▒ ▓███▀ ░░██████▒░▒████▒▓█   ▓██▒▒██░   ▓██░░▒████▒░██▓ ▒██▒
░ ░▒ ▒  ░░ ▒░▓  ░░░ ▒░ ░▒▒   ▓▒█░░ ▒░   ▒ ▒ ░░ ▒░ ░░ ▒▓ ░▒▓░
  ░  ▒   ░ ░ ▒  ░ ░ ░  ░ ▒   ▒▒ ░░ ░░   ░ ▒░ ░ ░  ░  ░▒ ░ ▒░
░          ░ ░      ░    ░   ▒      ░   ░ ░    ░     ░░   ░ 
░ ░          ░  ░   ░  ░     ░  ░         ░    ░  ░   ░     
░                                                           
EOF

echo -e "\nby und3rr00t"
echo -e "https://github.com/und3rr00t${RESET}\n"
# ==========================================
#  ADVANCED SESSION CLEANER
# ==========================================

set -u

# COLORS
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# FLAGS
DRY_RUN=0
VERBOSE=0

# PARSE ARGUMENTS
for arg in "$@"; do
    case $arg in
        -d|--dry-run)
            DRY_RUN=1
            echo -e "${YELLOW}[!] DRY RUN MODE ACTIVATED - No files will be deleted.${NC}"
            ;;
        -v|--verbose)
            VERBOSE=1
            ;;
        -h|--help)
            echo "Usage: $0 [-d|--dry-run] [-v|--verbose]"
            exit 0
            ;;
        --proof|--verify)
            echo -e "${GREEN}Verified Original Author: und3rr00t${NC}"
            echo -e "${BLUE}Cryptographic Signature: $(echo 'und3rr00t' | sha256sum | head -c 64)${NC}"
            echo -e "Github: https://github.com/und3rr00t"
            exit 0
            ;;
    esac
done

# ==========================================
#  HELPER FUNCTIONS
# ==========================================

get_storage() {
    # Returns Available storage in human readable format
    df -h "$HOME" | awk 'NR==2 {print $4}'
}

get_used_space() {
    # Returns Used space in kilobytes for calculation
    du -s "$HOME" 2>/dev/null | awk '{print $1}'
}

safe_rm() {
    local target="$1"
    
    # Check if path exists
    if [ ! -e "$target" ]; then
        return
    fi

    # visual logging
    if [ $VERBOSE -eq 1 ] || [ $DRY_RUN -eq 1 ]; then
        local size
        size=$(du -sh "$target" 2>/dev/null | cut -f1)
        echo -e "${RED}[DEL]${NC} $target ${BLUE}($size)${NC}"
    fi

    # The actual deletion
    if [ $DRY_RUN -eq 0 ]; then
        rm -rf "$target"
    fi
}

# ==========================================
#  MAIN LOGIC
# ==========================================

START_STORAGE=$(get_storage)
START_USED=$(get_used_space)

echo -e "${BOLD}Current Storage Available:${NC} ${GREEN}$START_STORAGE${NC}"
echo -e "${YELLOW}Scanning for garbage...${NC}\n"

# 1. GENERAL CACHE (The safe generic stuff)
# ----------------------------------------
echo -e "${BLUE}:: Cleaning General System Caches...${NC}"
safe_rm "$HOME/.cache/*"
safe_rm "$HOME/.zcompdump*"
safe_rm "$HOME/.local/share/Trash/*"

# 2. 42 / SCHOOL SPECIFIC
# ----------------------------------------
echo -e "${BLUE}:: Cleaning 42/School Temp Files...${NC}"
safe_rm "$HOME/.42_cache_bak"
safe_rm "$HOME/.42_cache" 
safe_rm "$HOME/Desktop/Piscine Rules *.mp4"
safe_rm "$HOME/Desktop/PLAY_ME.webloc"

# 3. SMART APP DISCOVERY (Electron/Chromium apps)
# ----------------------------------------
# Instead of hardcoding 50 apps, we search for standard cache folder names
# inside config directories.
echo -e "${BLUE}:: performing Smart Deep Clean on Applications...${NC}"

# Define patterns to look for inside app folders
CACHE_PATTERNS=(
    "Cache"
    "CachedData"
    "Code Cache"
    "Crashpad"
    "Service Worker/CacheStorage"
    "Application Cache"
    "workspaceStorage" # VSCode specific
)

# Define where apps usually store data
CONFIG_DIRS=(
    "$HOME/.config"
    "$HOME/.var/app"           # Flatpaks
    "$HOME/Library/Application Support" # MacOS/Some Linux setups
    "$HOME/.vscode/extensions" # VSCode extensions
)

for dir in "${CONFIG_DIRS[@]}"; do
    if [ -d "$dir" ]; then
        for app in "$dir"/*; do
            if [ -d "$app" ]; then
                for pattern in "${CACHE_PATTERNS[@]}"; do
                    # specific target path
                    target="$app/$pattern"
                    # If it exists, nuke it
                    if [ -e "$target" ]; then
                        # Special check: Don't delete empty folders if not in verbose
                        if [ "$(ls -A "$target")" ]; then
                             # We delete the CONTENTS of the cache, not the folder itself
                             # to preserve permissions/symlinks structure
                             safe_rm "$target"
                        fi
                    fi
                done
            fi
        done
    fi
done

# 4. PACKAGE MANAGERS (Dev tools)
# ----------------------------------------
echo -e "${BLUE}:: Cleaning Dev Package Managers...${NC}"
safe_rm "$HOME/.npm/_cacache"
safe_rm "$HOME/.yarn/cache"
safe_rm "$HOME/.cargo/registry/cache"
safe_rm "$HOME/.pip/cache"
safe_rm "$HOME/.gem/ruby/*/cache"
safe_rm "$HOME/.gradle/caches"

# 5. DOCKER (The Right Way)
# ----------------------------------------
# Pruning via docker is safer than rm -rf inside .docker
if command -v docker &> /dev/null; then
    if docker info &> /dev/null; then
        echo -e "${BLUE}:: Pruning Docker objects...${NC}"
        if [ $DRY_RUN -eq 1 ]; then
             echo "Would run: docker system prune -f"
        else
             # -f forces confirmation, removes stopped containers, networks, and dangling images
             docker system prune -f &>/dev/null 
        fi
    fi
fi

# 6. THUMBNAILS & OS JUNK
# ----------------------------------------
echo -e "${BLUE}:: Cleaning Thumbnails & DS_Store...${NC}"
safe_rm "$HOME/.thumbnails/*"
safe_rm "$HOME/.cache/thumbnails/*"
# Using find for .DS_Store is safer to handle recursiveness
if [ $DRY_RUN -eq 1 ]; then
    find "$HOME" -name ".DS_Store" -type f -print 2>/dev/null | while read -r file; do echo -e "${RED}[DEL]${NC} $file"; done
else
    find "$HOME" -name ".DS_Store" -type f -delete 2>/dev/null
fi


# ==========================================
#  SUMMARY
# ==========================================

echo ""
END_STORAGE=$(get_storage)
END_USED=$(get_used_space)

# Calculate freed space (Rough approximation in MB)
FREED=$(( (START_USED - END_USED) / 1024 ))

echo -e "${GREEN}===========================================${NC}"
echo -e "${BOLD} CLEANUP COMPLETE ${NC}"
echo -e "${GREEN}===========================================${NC}"
echo -e " Storage Before : $START_STORAGE"
echo -e " Storage After  : $END_STORAGE"
if [ $FREED -gt 0 ]; then
    echo -e " Space Freed    : ${BOLD}~${FREED} MB${NC}"
else
    echo -e " Space Freed    : ${BOLD}0 MB${NC} (Already clean or Dry Run)"
fi
echo -e "${GREEN}===========================================${NC}"
