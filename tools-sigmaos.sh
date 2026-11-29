#!/bin/bash
# tools-sigmaos.sh - Interconnect tool for SigmaOS-pkgfile
# Provides integration with other SigmaOS components.

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

usage() {
    cat <<EOF
Usage: tools-sigmaos.sh <command> [args]

Commands:
  info        Show component information
  search      Search for file pattern
  update      Update file database
  list        List files in package
  peers       List peer components
  link        Link with peer components
  status      Show component status
  sync        Sync with peer components

Examples:
  tools-sigmaos.sh info
  tools-sigmaos.sh search /usr/bin/bash
  tools-sigmaos.sh update
  tools-sigmaos.sh list firefox
EOF
}

case "${1:-}" in
    info)
        echo "Component: SigmaOS-pkgfile"
        echo "Kind: tool"
        echo "Version: 0.1.0"
        echo "Provides: file-lookup, pkgfile, package-owner"
        echo "Depends: sigmaos-pacman, sigmaos-pm"
        ;;
    search)
        shift
        "$SCRIPT_DIR/sigmaos-pkgfile" "$@"
        ;;
    update)
        "$SCRIPT_DIR/sigmaos-pkgfile" --update
        ;;
    list)
        shift
        "$SCRIPT_DIR/sigmaos-pkgfile" --list "$@"
        ;;
    peers)
        echo "Peer components:"
        echo "  - SigmaOS-pacman (Arch PM wrapper)"
        echo "  - SigmaOS-pm (package manager dispatcher)"
        echo "  - SigmaOS-pkg-solver (dependency solver)"
        ;;
    link)
        echo "Linking with peers..."
        for peer in sigmaos-pacman sigmaos-pm; do
            if command -v "$peer" &>/dev/null || [[ -f "/usr/local/bin/$peer" ]]; then
                echo "  ✓ $peer found"
            else
                echo "  ✗ $peer not found"
            fi
        done
        ;;
    status)
        echo "SigmaOS-pkgfile status:"
        echo "  Script: $SCRIPT_DIR/sigmaos-pkgfile"
        echo "  Executable: $(test -x "$SCRIPT_DIR/sigmaos-pkgfile" && echo yes || echo no)"
        echo "  Database: ${PKGFILE_DB:-/var/cache/sigmaos/pkgfile.db}"
        ;;
    sync)
        "$SCRIPT_DIR/sigmaos-pkgfile" --update
        ;;
    *)
        usage
        exit 1
        ;;
esac
