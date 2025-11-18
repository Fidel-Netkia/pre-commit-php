# Tests for pre-commit-php

This directory contains automated tests for the pre-commit hooks in this repository.

## Overview

The test suite validates the functionality of various pre-commit hook scripts including:
- `php-lint.sh` - PHP syntax checking
- `php-unit.sh` - PHPUnit test runner
- `php-cs.sh` - PHP CodeSniffer
- And other hooks

## Running Tests

### Run All Tests

To run all test suites at once:

```bash
bash tests/run-tests.sh
```

or

```bash
cd tests && ./run-tests.sh
```

### Run Individual Test Suites

You can run individual test suites:

```bash
bash tests/test-php-lint.sh
bash tests/test-php-unit.sh
bash tests/test-php-cs.sh
```

## Test Structure

```
tests/
├── run-tests.sh           # Master test runner
├── test-php-lint.sh       # Tests for php-lint.sh
├── test-php-unit.sh       # Tests for php-unit.sh
├── test-php-cs.sh         # Tests for php-cs.sh
├── fixtures/              # Test fixtures
│   ├── valid.php          # Valid PHP file
│   ├── valid2.php         # Another valid PHP file
│   └── invalid_syntax.php # PHP file with syntax errors
└── README.md              # This file
```

## Test Fixtures

The `fixtures/` directory contains sample PHP files used for testing:

- **valid.php** - A properly formatted PHP class with no syntax errors
- **valid2.php** - Another valid PHP file with namespaces
- **invalid_syntax.php** - A PHP file with intentional syntax errors for testing error detection

## Requirements

- **bash** - All tests are written in bash
- **php** - Required for php-lint tests
- **phpunit** (optional) - Required for comprehensive php-unit tests
- **phpcs** (optional) - Required for comprehensive php-cs tests

## Adding New Tests

To add a new test suite:

1. Create a new test script following the naming convention: `test-<hook-name>.sh`
2. Make it executable: `chmod +x tests/test-<hook-name>.sh`
3. Follow the existing test structure with colored output and summary
4. The master test runner will automatically discover and run it

## Test Output

Tests provide colored output:
- ✓ Green checkmark for passing tests
- ✗ Red X for failing tests
- ⚠ Yellow warning for skipped tests

Each test suite provides a summary showing:
- Total tests run
- Tests passed
- Tests failed

## Continuous Integration

These tests are designed to be run in CI/CD pipelines. The test runner exits with:
- Exit code 0 if all tests pass
- Exit code 1 if any tests fail

Example CI usage:
```bash
# In your CI script
bash tests/run-tests.sh || exit 1
```
