#!/bin/bash

# ==============================================================================
#  SESSION CLEANER
#  -----------------------------------------------------------------------------
#  Author:      und3rr00t
#  Profile:     https://github.com/und3rr00t
#  Copyright:   (c) 2026 und3rr00t
#  Description: Advanced deep cleaning tool for Linux/42 School environments.
# ==============================================================================

GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

# Configuration
INSTALL_DIR="$HOME/.local/bin"
SOURCE_FILE="clean.sh"
TARGET_BIN_NAME="Super_Cleaner"
ALIAS_NAME="clean"

echo -e "${BLUE}:: initializing installation by und3rr00t...${NC}"

if [ ! -d "$INSTALL_DIR" ]; then
    mkdir -p "$INSTALL_DIR"
    echo -e "${BLUE}:: Created directory $INSTALL_DIR${NC}"
fi

if [ ! -f "$SOURCE_FILE" ]; then
    echo -e "${RED}Error: $SOURCE_FILE not found! Make sure you run this inside the repo.${NC}"
    exit 1
fi

cp "$SOURCE_FILE" "$INSTALL_DIR/$TARGET_BIN_NAME"
chmod +x "$INSTALL_DIR/$TARGET_BIN_NAME"
echo -e "${GREEN}✓ Script installed to $INSTALL_DIR/$TARGET_BIN_NAME${NC}"

SHELL_RC=""
if [ -n "$ZSH_VERSION" ] || [[ "$SHELL" == */zsh ]]; then
    SHELL_RC="$HOME/.zshrc"
elif [ -n "$BASH_VERSION" ] || [[ "$SHELL" == */bash ]]; then
    SHELL_RC="$HOME/.bashrc"
else
    echo -e "${RED}:: Could not detect ZSH or BASH. Please add alias manually.${NC}"
fi

if [ -n "$SHELL_RC" ]; then
    if grep -q "alias $ALIAS_NAME=" "$SHELL_RC"; then
        echo -e "${BLUE}:: Alias '$ALIAS_NAME' already exists in $SHELL_RC. Skipping.${NC}"
    else
        echo "" >> "$SHELL_RC"
        echo "# Super Cleaner by und3rr00t" >> "$SHELL_RC"
        echo "alias $ALIAS_NAME='$INSTALL_DIR/$TARGET_BIN_NAME'" >> "$SHELL_RC"
        echo -e "${GREEN}✓ Alias '$ALIAS_NAME' added to $SHELL_RC${NC}"
    fi
fi

echo -e "${BLUE}:: Cleaning up installation files...${NC}"

CURRENT_DIR=$(pwd)
SCRIPT_DIR=$(dirname "$(realpath "$0")")

if [[ "$SCRIPT_DIR" == "$HOME" ]] || [[ "$SCRIPT_DIR" == "/" ]]; then
    echo -e "${RED}:: Safety Stop: Script running from root or home. Skipping deletion.${NC}"
else
    cd ..
    rm -rf "$CURRENT_DIR"
    echo -e "${GREEN}✓ Repository removed.${NC}"
fi

echo -e "${GREEN}==========================================${NC}"
echo -e "${GREEN}   INSTALLATION COMPLETE${NC}"
echo -e "${GREEN}==========================================${NC}"
echo -e "1. Run: source $SHELL_RC"
echo -e "2. Type: $ALIAS_NAME"
