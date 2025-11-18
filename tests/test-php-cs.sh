#!/bin/bash

################################################################################
# Test Suite for php-cs.sh (PHP CodeSniffer)
################################################################################

# Colors for output
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m' # No Color

# Test counters
TESTS_RUN=0
TESTS_PASSED=0
TESTS_FAILED=0

# Get script directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROJECT_ROOT="$(dirname "$SCRIPT_DIR")"
FIXTURES_DIR="$SCRIPT_DIR/fixtures"

# Function to print test result
print_result() {
    local test_name="$1"
    local result="$2"
    
    TESTS_RUN=$((TESTS_RUN + 1))
    
    if [ "$result" = "PASS" ]; then
        echo -e "${GREEN}✓${NC} $test_name"
        TESTS_PASSED=$((TESTS_PASSED + 1))
    else
        echo -e "${RED}✗${NC} $test_name"
        TESTS_FAILED=$((TESTS_FAILED + 1))
    fi
}

echo -e "${YELLOW}================================${NC}"
echo -e "${YELLOW}Testing php-cs.sh${NC}"
echo -e "${YELLOW}================================${NC}"
echo

# Check if phpcs is available
if ! command -v phpcs &> /dev/null && [ ! -f "vendor/bin/phpcs" ] && [ ! -f "phpcs.phar" ]; then
    echo -e "${YELLOW}⚠${NC} phpcs not found - skipping php-cs tests"
    echo "  Install phpcs to run these tests"
    echo
    exit 0
fi

# Test 1: Script exists and is executable
if [ -x "$PROJECT_ROOT/pre_commit_hooks/php-cs.sh" ]; then
    print_result "php-cs.sh is executable" "PASS"
else
    print_result "php-cs.sh is executable" "FAIL"
fi

echo
echo -e "${YELLOW}================================${NC}"
echo -e "${YELLOW}Test Summary${NC}"
echo -e "${YELLOW}================================${NC}"
echo "Tests Run:    $TESTS_RUN"
echo -e "Tests Passed: ${GREEN}$TESTS_PASSED${NC}"
echo -e "Tests Failed: ${RED}$TESTS_FAILED${NC}"
echo

if [ $TESTS_FAILED -eq 0 ]; then
    echo -e "${GREEN}All tests passed!${NC}"
    exit 0
else
    echo -e "${RED}Some tests failed!${NC}"
    exit 1
fi
