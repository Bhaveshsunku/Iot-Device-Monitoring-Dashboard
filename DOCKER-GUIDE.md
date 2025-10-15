# Running the IoT Monitoring Project with Docker

This guide will help you run the IoT Monitoring project using Docker and connect to the application once it's running.

## Prerequisites

- Docker Desktop installed and running
- Project files in C:\Users\hp\OneDrive\Desktop\sse

## Step 1: Build and Run with Docker Compose

1. Open PowerShell and navigate to the project directory:
   ```powershell
   cd C:\Users\hp\OneDrive\Desktop\sse
   ```

2. Run Docker Compose to build and start all services:
   ```powershell
   docker-compose up --build
   ```

   This command will:
   - Build the IoT monitoring application
   - Pull and run MongoDB and Mosquitto MQTT images
   - Set up the network between containers
   - Map all necessary ports to your local machine

   You should see output logs from all three services. Wait until you see messages indicating that the app is running, typically something like "Server running on port 3000".

## Step 2: Accessing the Application

Once the containers are running:

1. **Open your web browser** and navigate to:
   ```
   http://localhost:3000
   ```

2. You should see the IoT Monitoring dashboard login page.

3. **Register a new account**:
   - Click "Register" or navigate to http://localhost:3000/register
   - Create an account with email and password
   - After registration, you'll be logged in automatically

4. **Add IoT Devices**:
   - Once logged in, navigate to the devices section
   - Click "Add New Device"
   - Fill in device details (name, type)
   - Save the device

## Step 3: Simulating IoT Device Data

To simulate data from IoT devices:

1. **Note the MQTT topic** for your device from the device details page
   (Format will be something like: `device/{userId}/{deviceId}`)

2. **Send test data using an MQTT client**:
   - Use MQTT Explorer, Mosquitto client, or another MQTT client
   - Connect to `localhost:1883`
   - Publish a message to your device topic with JSON data:
     ```json
     {"value": 25.5, "type": "temperature"}
     ```

3. **Watch the dashboard update** with the new sensor reading

## Troubleshooting

If you encounter issues:

1. **Check Docker containers**:
   ```powershell
   docker ps
   ```
   Ensure all three containers (app, mongo, mqtt) are running

2. **View container logs**:
   ```powershell
   docker logs iot-monitoring
   ```

3. **Network issues**:
   - Ensure ports 3000, 27017, and 1883 are not being used by other applications
   - Check that Docker Desktop has network access

4. **Reset containers**:
   ```powershell
   docker-compose down
   docker-compose up --build
   ```

## Stopping the Application

When you're finished:

1. Press `Ctrl+C` in the terminal where docker-compose is running

2. Or run the following command in a new terminal:
   ```powershell
   cd C:\Users\hp\OneDrive\Desktop\sse
   docker-compose down
   ```

This will stop and remove the containers while preserving your data volumes.

---

If you have any questions or need further assistance, refer to the documentation in the `docs` folder.