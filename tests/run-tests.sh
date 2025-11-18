#!/bin/bash

################################################################################
# Master Test Runner for pre-commit-php
# 
# This script runs all available tests for the pre-commit hooks
################################################################################

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
BOLD='\033[1m'
NC='\033[0m' # No Color

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Test suite counters
TOTAL_SUITES=0
PASSED_SUITES=0
FAILED_SUITES=0

echo -e "${BLUE}${BOLD}================================${NC}"
echo -e "${BLUE}${BOLD}Pre-Commit PHP - Test Runner${NC}"
echo -e "${BLUE}${BOLD}================================${NC}"
echo

# Function to run a test suite
run_test_suite() {
    local test_script="$1"
    local test_name=$(basename "$test_script" .sh)
    
    TOTAL_SUITES=$((TOTAL_SUITES + 1))
    
    echo -e "${YELLOW}Running: $test_name${NC}"
    echo "----------------------------------------"
    
    if [ -x "$test_script" ]; then
        if bash "$test_script"; then
            PASSED_SUITES=$((PASSED_SUITES + 1))
            echo
        else
            FAILED_SUITES=$((FAILED_SUITES + 1))
            echo
        fi
    else
        echo -e "${RED}✗${NC} Test script not executable: $test_script"
        FAILED_SUITES=$((FAILED_SUITES + 1))
        echo
    fi
}

# Find and run all test scripts
for test_script in "$SCRIPT_DIR"/test-*.sh; do
    if [ -f "$test_script" ]; then
        run_test_suite "$test_script"
    fi
done

# Print final summary
echo -e "${BLUE}${BOLD}================================${NC}"
echo -e "${BLUE}${BOLD}Final Test Summary${NC}"
echo -e "${BLUE}${BOLD}================================${NC}"
echo "Test Suites Run:    $TOTAL_SUITES"
echo -e "Test Suites Passed: ${GREEN}$PASSED_SUITES${NC}"
echo -e "Test Suites Failed: ${RED}$FAILED_SUITES${NC}"
echo

if [ $FAILED_SUITES -eq 0 ]; then
    echo -e "${GREEN}${BOLD}✓ All test suites passed!${NC}"
    exit 0
else
    echo -e "${RED}${BOLD}✗ Some test suites failed!${NC}"
    exit 1
fi
