#!/bin/bash
set -euo pipefail

DRY_RUN=false
FORCE=false
TEST_MODE=false

show_help() {
    cat << EOF
Usage: $(basename "$0") [OPTIONS]

Options:
  -h, --help              Show this help message and exit
  -n, --dry-run           Stow dry run
  -f, --force             Stow --adapt (force)
  -t, --test              Test mode
Examples:
  $(basename "$0") 
  $(basename "$0") --dry-run -f
  $(basename "$0") --help
  $(basename "$0") -t
EOF
}

while [[ $# -gt 0 ]]; do
    case $1 in
        -h|--help)  # -h
            show_help
            exit 0
            ;;
        -n|--dry-run)  # -n
            DRY_RUN=true
            shift
            ;;
        -f|--force)  # -f
            FORCE=true
            shift
            ;;
        -t|--test)  # -t
            TEST_MODE=true
            shift
            ;;
        --)  # End of options
            shift
            break
            ;;
        -*)  # Unknown option
            echo "Error: Unknown option $1" >&2
            show_help
            exit 1
            ;;
        *)   # Positional argument
            break
            ;;
    esac
done

# Shift processed arguments
shift $((OPTIND - 1))

CONFIG_FILE="pkglist.txt"

if [[ ! -f "$CONFIG_FILE" ]]; then
    echo "There is no $CONFIG_FILE"
    exit 1
fi

if ! command -v stow &> /dev/null; then
    echo "Stow isn't installed, not good"
    exit 1
fi

echo "Reading '$CONFIG_FILE' ..."
PACKAGES=()
while IFS= read -r line || [[ -n $line ]]; do
    trimmed="${line#"${line%%[![:space:]]*}"}"
    trimmed="${trimmed%"${trimmed##*[![:space:]]}"}"
    
    if [[ -z "$trimmed" ]] || [[ "$trimmed" =~ ^# ]]; then
        continue
    fi
    
    PACKAGES+=("$trimmed")
done < "$CONFIG_FILE"

echo "Finished reading config file"

if [[ ${#PACKAGES[@]} -eq 0 ]]; then
    echo "Warning: No packages found in $CONFIG_FILE"
    exit 0
fi

echo "Started stowing packages"

STOW_OPTS=("--restow" "-v" "-t" "$HOME")

if [[ "$DRY_RUN" == true ]]; then
    STOW_OPTS+=("-n")
fi

if [[ "$FORCE" == true ]]; then
    STOW_OPTS+=("--adopt")
fi

echo "Reading '$CONFIG_FILE' ... Found ${#PACKAGES[@]} package(s)"
echo "Started stowing packages..."

if [[ "$TEST_MODE" == true ]]; then
    echo "=== TEST MODE ==="
    echo "Packages: ${PACKAGES[*]}"
    echo "Command: stow ${STOW_OPTS[*]} ~ <package>"
    echo "================="
    exit 0
fi

for pkg in "${PACKAGES[@]}"; do
    if [[ ! -d "$pkg" ]]; then
        echo "Warning: Directory '$pkg' not found, skipping..." >&2
        continue
    fi
    
    echo "Stowing $pkg..."
    stow "${STOW_OPTS[@]}" "$pkg" || echo "Failed to stow $pkg" >&2
done

echo "Dotfiles stowed successfully!"
