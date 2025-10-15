# Software Requirements Specification (SRS)
## IoT Device Monitoring Dashboard

### 1. Purpose
The purpose of this project is to develop an IoT Device Monitoring Dashboard that allows users to monitor and visualize data from IoT devices in real-time. The system will collect data from various IoT sensors via MQTT protocol, store it in MongoDB, and display it in an easy-to-understand dashboard with authentication for security.

### 2. Functional Requirements

#### 2.1 User Authentication
- FR1.1: The system shall provide a secure login mechanism for users.
- FR1.2: The system shall allow users to register with email and password.
- FR1.3: The system shall enable users to reset their passwords.

#### 2.2 Device Management
- FR2.1: The system shall allow users to register new IoT devices with unique IDs.
- FR2.2: The system shall enable users to view a list of all their registered devices.
- FR2.3: The system shall permit users to remove devices from the monitoring system.

#### 2.3 Data Visualization
- FR3.1: The system shall display real-time sensor data from connected devices.
- FR3.2: The system shall provide historical data views with filtering options.
- FR3.3: The system shall allow users to set up alerts for specific threshold values.

#### 2.4 MQTT Integration
- FR4.1: The system shall establish MQTT connections to receive data from IoT devices.
- FR4.2: The system shall handle reconnections if the MQTT broker connection is lost.
- FR4.3: The system shall process and store incoming MQTT messages in MongoDB.

### 3. Non-Functional Requirements

#### 3.1 Security
- NFR1.1: The system shall encrypt all passwords using bcrypt or equivalent technology.
- NFR1.2: The system shall implement JWT (JSON Web Tokens) for authentication.
- NFR1.3: The system shall validate all user inputs to prevent injection attacks.

#### 3.2 Performance
- NFR2.1: The dashboard shall update with new IoT data within 2 seconds of receiving it.
- NFR2.2: The system shall support at least 100 simultaneous device connections.
- NFR2.3: Database queries shall return results in less than 1 second for basic operations.

#### 3.3 Reliability
- NFR3.1: The system shall have 99% uptime.
- NFR3.2: The system shall implement data backup procedures every 24 hours.

#### 3.4 Usability
- NFR4.1: The dashboard shall be responsive and work on mobile devices.
- NFR4.2: The system shall provide clear error messages to users.

### 4. Constraints

#### 4.1 Technical Constraints
- The system shall be built using Node.js for the backend server.
- MongoDB will be used for data storage.
- MQTT protocol will be used for IoT device communication.
- The system will be containerized using Docker.
- Kubernetes will be used for deployment and scaling.

#### 4.2 Business Constraints
- The project must be completed within the scope of the lab exercise.
- No third-party authentication services (like Auth0, Firebase) should be used.

### 5. Acceptance Criteria

#### 5.1 User Authentication
- AC1.1: Users can successfully register, login, and logout.
- AC1.2: Unauthorized access attempts are blocked and logged.

#### 5.2 IoT Device Integration
- AC2.1: The system successfully receives and processes MQTT messages from devices.
- AC2.2: Device data is correctly stored in the database.

#### 5.3 Dashboard Functionality
- AC3.1: Real-time data is displayed without manual page refresh.
- AC3.2: Historical data can be filtered and viewed in charts.

#### 5.4 Security
- AC4.1: All sensitive data is encrypted in transit and at rest.
- AC4.2: Input validation prevents common attacks like XSS and injection.

#### 5.5 Deployment
- AC5.1: The application runs successfully in a Docker container.
- AC5.2: The application deploys and functions correctly in a Kubernetes environment.