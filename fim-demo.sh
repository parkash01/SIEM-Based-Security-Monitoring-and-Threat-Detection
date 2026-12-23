#!/usr/bin/env bash
set -euo pipefail

# Safe FIM demonstration: affects only one file in the configured test directory.
TEST_DIR="${FIM_TEST_DIR:-/root/fim-test}"
TEST_FILE="$TEST_DIR/test.txt"
ACTION="${1:-}"

if [[ "$EUID" -ne 0 ]]; then
  echo "Run with sudo/root so the test path is accessible." >&2
  exit 1
fi

mkdir -p "$TEST_DIR"
case "$ACTION" in
  create)
    printf 'SIEM FIM test file\n' > "$TEST_FILE"
    echo "Created: $TEST_FILE"
    ;;
  modify)
    if [[ ! -f "$TEST_FILE" ]]; then
      echo "Test file does not exist. Run: sudo $0 create" >&2
      exit 1
    fi
    printf 'Modified at %s\n' "$(date -Is)" >> "$TEST_FILE"
    echo "Modified: $TEST_FILE"
    ;;
  delete)
    if [[ ! -f "$TEST_FILE" ]]; then
      echo "Test file does not exist: $TEST_FILE" >&2
      exit 1
    fi
    rm -- "$TEST_FILE"
    echo "Deleted: $TEST_FILE"
    ;;
  *)
    echo "Usage: sudo $0 {create|modify|delete}" >&2
    echo "Optional: FIM_TEST_DIR=/path/to/test-dir" >&2
    exit 2
    ;;
esac
