# Data Flow Diagram (Level 0)
## IoT Device Monitoring Dashboard

```
┌────────────┐         ┌───────────────────────┐         ┌────────────┐
│            │         │                       │         │            │
│    User    │◄───────►│   IoT Monitoring App  │◄───────►│  Database  │
│            │         │                       │         │            │
└────────────┘         └───────────────────────┘         └────────────┘
                                  ▲
                                  │
                                  │
                                  ▼
                        ┌───────────────────┐
                        │                   │
                        │   IoT Devices     │
                        │   (MQTT)          │
                        │                   │
                        └───────────────────┘
```

## Process Description

### 1. User Authentication Flow
- User sends login credentials (username/password) to the App
- App validates credentials against stored data in Database
- App returns JWT token to User upon successful authentication
- App returns error message upon failed authentication

### 2. Device Registration Flow
- User sends device registration request with device details
- App validates the request and stores device information in Database
- App returns confirmation of device registration to User

### 3. IoT Data Collection Flow
- IoT Devices send data via MQTT protocol to the App
- App processes the MQTT messages
- App stores device data in Database

### 4. Dashboard Data Retrieval Flow
- User requests dashboard data
- App queries Database for relevant device data
- App processes and formats the data
- App returns formatted data to User for display

### 5. Alert Configuration Flow
- User configures alert thresholds for devices
- App stores alert configurations in Database
- App monitors incoming device data against alert thresholds
- App sends notifications to User when thresholds are exceeded

## Data Elements

### User Data
- User ID
- Email
- Password (hashed)
- Name
- Role

### Device Data
- Device ID
- Device Name
- Device Type
- Owner ID (User ID)
- Registration Date
- Status

### Sensor Data
- Timestamp
- Device ID
- Sensor Type
- Value
- Unit

### Alert Configuration
- Alert ID
- Device ID
- Metric
- Threshold Value
- Condition (>, <, =, etc.)
- Notification Method

## Instructions for Draw.io Implementation

1. Open Draw.io (https://app.diagrams.net/)
2. Create a new diagram
3. Use the standard DFD notation:
   - External entities: rectangles (User, IoT Devices)
   - Processes: rounded rectangles (IoT Monitoring App)
   - Data stores: open-ended rectangles (Database)
   - Data flows: arrows with labels
4. Follow the Level 0 structure shown in the ASCII diagram above
5. Add appropriate labels to all data flows
6. Export the diagram as PNG when complete