#!/bin/bash
# Function to detect shell
detect_shell() {
    if [ -n "$ZSH_VERSION" ]; then
        echo ".zshrc"
    elif [ -n "$BASH_VERSION" ]; then
        echo ".bash_profile"
    else
        echo ""
    fi
}
echo "Checking for Homebrew..."
# Check if Homebrew is installed
if ! command -v brew &> /dev/null; then
    echo "Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    # Load Homebrew into shell for this script
    eval "$(/opt/homebrew/bin/brew shellenv)"
else
    echo "Homebrew is already installed."
fi
# Install or upgrade Git
if brew list git &> /dev/null; then
    echo "Git is already installed. Upgrading..."
    brew upgrade git
else
    echo "Installing Git..."
    brew install git
fi
# Get user shell config file
SHELL_RC=$(detect_shell)
if [ -z "$SHELL_RC" ]; then
    echo "Unsupported shell. Please add '/opt/homebrew/bin' to your PATH manually."
else
    SHELL_RC_PATH="$HOME/$SHELL_RC"
    echo "Updating PATH in $SHELL_RC_PATH..."
    if ! grep -q '/opt/homebrew/bin' "$SHELL_RC_PATH"; then
        echo 'export PATH="/opt/homebrew/bin:$PATH"' >> "$SHELL_RC_PATH"
        echo "Added Homebrew to PATH in $SHELL_RC_PATH"
    else
        echo "Homebrew path already exists in $SHELL_RC_PATH"
    fi
    echo "Reloading shell config..."
    source "$SHELL_RC_PATH"
fi
# Verify Git
echo "Verifying Git installation:"
which git
git --version










