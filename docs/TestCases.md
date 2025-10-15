# Test Cases
## IoT Device Monitoring Dashboard

| Test ID | Test Type | Test Description | Test Steps | Expected Result | Actual Result | Status |
|---------|-----------|------------------|------------|-----------------|---------------|--------|
| TC-001  | Functional | User Login with Valid Credentials | 1. Navigate to login page<br>2. Enter valid email: user@example.com<br>3. Enter valid password: Password123!<br>4. Click Login button | 1. User is authenticated<br>2. User is redirected to dashboard<br>3. Welcome message displays user name<br>4. Dashboard shows user's registered devices | | |
| TC-002  | Security | SQL Injection Prevention in Login Form | 1. Navigate to login page<br>2. Enter email: user@example.com' OR '1'='1<br>3. Enter password: anything<br>4. Click Login button | 1. Authentication fails<br>2. Error message displayed: "Invalid email or password"<br>3. User remains on login page<br>4. Failed login attempt is logged | | |
| TC-003  | Negative | Device Registration with Invalid Data | 1. Navigate to device registration page<br>2. Enter empty device name<br>3. Enter valid device type: "temperature"<br>4. Submit the form | 1. Form submission fails<br>2. Validation error displayed: "Device name is required"<br>3. Form remains with entered data<br>4. User can correct and resubmit | | |

## Test Case Detail Explanations

### TC-001: User Login with Valid Credentials (Functional Test)

**Purpose**: Verify that the authentication system correctly allows access to legitimate users.

**Preconditions**:
- User account with email "user@example.com" exists in the system
- User's password is "Password123!"
- User has at least one device registered

**Test Environment**:
- Web browser: Chrome latest version
- Backend: Running Node.js application
- Database: MongoDB with test data loaded

**Test Data**:
- Email: user@example.com
- Password: Password123!

**Detailed Steps**:
1. Open web browser and navigate to the application's login page
2. Verify that login form is displayed with email and password fields
3. Enter "user@example.com" in the email field
4. Enter "Password123!" in the password field
5. Click the "Login" button

**Expected Results**:
1. System authenticates the user successfully
2. User is redirected to the dashboard page
3. Dashboard displays a welcome message with the user's name
4. Dashboard shows the list of devices registered by the user
5. No error messages are displayed
6. JWT token is stored in browser storage for session management

**Post-conditions**:
1. User remains logged in until logout or session expiration
2. Login event is recorded in system logs

### TC-002: SQL Injection Prevention in Login Form (Security Test)

**Purpose**: Verify that the login form is resistant to SQL injection attacks.

**Preconditions**:
- Application has SQL injection protection implemented
- System logs are configured to capture security events

**Test Environment**:
- Web browser: Chrome latest version
- Backend: Running Node.js application
- Database: MongoDB with user data

**Test Data**:
- Email: user@example.com' OR '1'='1
- Password: anything

**Detailed Steps**:
1. Open web browser and navigate to the application's login page
2. Enter "user@example.com' OR '1'='1" in the email field
3. Enter "anything" in the password field
4. Click the "Login" button

**Expected Results**:
1. Authentication attempt fails
2. System displays generic error message: "Invalid email or password"
3. User remains on the login page
4. No access to protected areas of the application is granted
5. Failed login attempt with injection pattern is logged with appropriate details
6. No database errors occur

**Post-conditions**:
1. User remains unauthenticated
2. Security event is logged with details of the attempt
3. After multiple failed attempts, account lockout mechanisms may activate

### TC-003: Device Registration with Invalid Data (Negative Test)

**Purpose**: Verify that the application properly validates device registration data and provides appropriate feedback.

**Preconditions**:
- User is authenticated and has access to device registration
- Input validation is implemented on the device registration form

**Test Environment**:
- Web browser: Chrome latest version
- Backend: Running Node.js application
- Database: MongoDB

**Test Data**:
- Device Name: [empty]
- Device Type: "temperature"

**Detailed Steps**:
1. Log in to the application
2. Navigate to the device registration page
3. Leave the "Device Name" field empty
4. Select "temperature" from the device type dropdown
5. Click the "Register Device" button

**Expected Results**:
1. Form submission is prevented
2. Validation error message is displayed: "Device name is required"
3. The form remains populated with the data entered (device type selection)
4. No database entry is created for the device
5. User can correct the input and resubmit

**Post-conditions**:
1. No device is created in the database
2. User remains on the device registration form with validation feedback
3. Previously entered valid data is preserved