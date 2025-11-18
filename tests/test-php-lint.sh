#!/bin/bash

################################################################################
# Test Suite for php-lint.sh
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

# Function to run test
run_test() {
    local test_name="$1"
    local expected_exit_code="$2"
    shift 2
    local command="$@"
    
    eval "$command" > /dev/null 2>&1
    local actual_exit_code=$?
    
    if [ "$actual_exit_code" -eq "$expected_exit_code" ]; then
        print_result "$test_name" "PASS"
    else
        print_result "$test_name" "FAIL"
        echo "  Expected exit code: $expected_exit_code, Got: $actual_exit_code"
    fi
}

echo -e "${YELLOW}================================${NC}"
echo -e "${YELLOW}Testing php-lint.sh${NC}"
echo -e "${YELLOW}================================${NC}"
echo

# Test 1: Valid PHP file should pass
run_test "php-lint.sh with valid PHP file" 0 \
    "$PROJECT_ROOT/pre_commit_hooks/php-lint.sh $FIXTURES_DIR/valid.php"

# Test 2: Invalid PHP file should fail
run_test "php-lint.sh with invalid PHP syntax" 1 \
    "$PROJECT_ROOT/pre_commit_hooks/php-lint.sh $FIXTURES_DIR/invalid_syntax.php"

# Test 3: Multiple valid files should pass
run_test "php-lint.sh with multiple valid files" 0 \
    "$PROJECT_ROOT/pre_commit_hooks/php-lint.sh $FIXTURES_DIR/valid.php $FIXTURES_DIR/valid2.php"

# Test 4: Mix of valid and invalid files should fail (check all mode)
run_test "php-lint.sh with mixed files (check all)" 1 \
    "$PROJECT_ROOT/pre_commit_hooks/php-lint.sh -s all $FIXTURES_DIR/valid.php $FIXTURES_DIR/invalid_syntax.php"

# Test 5: Mix of valid and invalid files should fail (stop at first)
run_test "php-lint.sh with mixed files (stop first)" 1 \
    "$PROJECT_ROOT/pre_commit_hooks/php-lint.sh -s first $FIXTURES_DIR/invalid_syntax.php $FIXTURES_DIR/valid.php"

# Test 6: No files provided should pass
run_test "php-lint.sh with no files" 0 \
    "$PROJECT_ROOT/pre_commit_hooks/php-lint.sh"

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
