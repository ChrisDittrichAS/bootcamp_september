# Robot Framework Login Test Automation

This repository contains automated test scripts for login functionality using Robot Framework with Browser Library.

## Project Structure

```
Training/
├── tests/
│   └── login_test.robot          # Test suite for login functionality
├── resources/
│   ├── keywords/
│   │   └── login_keywords.resource    # Reusable keywords for login
│   └── variables/
│       └── common.resource           # Common variables and settings
├── docs/
│   ├── index.html                   # Main documentation
│   ├── login_test.html             # Test suite documentation
│   ├── login_keywords.html         # Keywords documentation
│   └── common.html                 # Variables documentation
└── README.md
```

## Prerequisites

- Python 3.8 or newer
- pip (Python package installer)
- Node.js (for Browser Library)

## Setup Instructions

1. Create and activate virtual environment:
```bash
python -m venv venv
.\venv\Scripts\activate  # Windows
source venv/bin/activate  # Linux/Mac
```

2. Install dependencies:
```bash
pip install robotframework robotframework-browser
rfbrowser init
```

## Running Tests

### Basic Test Execution
```bash
robot tests/login_test.robot
```

### Advanced Test Execution Options

Run specific test cases:
```bash
robot -t "Successful Login" tests/login_test.robot
```

Run with different browser:
```bash
robot --variable BROWSER:firefox tests/login_test.robot
```

Custom output directory:
```bash
robot --outputdir results tests/login_test.robot
```

## Test Cases

1. Successful Login
   - Valid username and password
   - Verifies successful login message

2. Negative Test Cases
   - Invalid username
   - Invalid password
   - Empty username
   - Empty password

## Project Components

### Test Files
- `login_test.robot`: Main test suite containing all test cases

### Resource Files
- `login_keywords.resource`: Contains all login-related keywords
- `common.resource`: Contains shared variables and settings

## Documentation

Generated documentation is available in the `docs` folder:
1. Open `docs/index.html` in a web browser
2. Navigate through different sections:
   - Test Cases
   - Keywords
   - Variables

## Configuration

Default settings in `common.resource`:
- Browser: Chromium
- Default timeout: 5 seconds
- Test URL: https://practicetestautomation.com/practice-test-login/

## Best Practices

1. Use explicit waits instead of sleep
2. Implement proper error handling
3. Use race conditions for success/error states
4. Keep timeouts consistent (≤5s)
5. Maintain clear documentation

## GitHub Copilot Context

### Key Files
- `login_test.robot`: Main test suite
- `login_keywords.resource`: Core keywords
- `common.resource`: Shared variables

### Important Variables
```robotframework
${BROWSER}         chromium
${URL}             https://practicetestautomation.com/practice-test-login/
${VALID_USERNAME}  student
${VALID_PASSWORD}  Password123
```

### Core Keywords
```robotframework
Input Username
Input Password
Click Submit Button
Verify Successful Login
Verify Error Message
```

### Test Patterns
- Each test uses Setup/Teardown
- Explicit waits for elements
- Race conditions for success/error
- Clear verification steps

## Contributing

1. Follow Robot Framework style guide
2. Maintain documentation
3. Update test cases as needed
4. Keep resource files organized

## Test Results

Results are generated after each test run:
- `log.html`: Detailed test execution logs
- `report.html`: Test summary and statistics
- `output.xml`: Raw test data

---
For more information, refer to the documentation in the `docs` folder.

