# Test IoT Application Connection and Simulation

function Test-AppConnection {
    $url = "http://localhost:3000"
    
    Write-Output "Testing connection to IoT Monitoring Application at $url..."
    
    try {
        $response = Invoke-WebRequest -Uri $url -Method GET -UseBasicParsing
        if ($response.StatusCode -eq 200) {
            Write-Output "CONNECTION SUCCESSFUL!"
            Write-Output "Status Code: $($response.StatusCode)"
            Write-Output "The application is running and accessible at $url"
            return $true
        }
        else {
            Write-Output "Connection failed with status code: $($response.StatusCode)"
            return $false
        }
    }
    catch {
        Write-Output "CONNECTION FAILED!"
        Write-Output "Error: $_"
        Write-Output ""
        Write-Output "Possible reasons:"
        Write-Output "1. The application is not running"
        Write-Output "2. Docker containers are not running properly"
        Write-Output "3. Network port 3000 is blocked"
        
        # Check if Docker containers are running
        Write-Output ""
        Write-Output "Checking Docker containers..."
        docker ps
        
        return $false
    }
}

function Show-Instructions {
    Write-Output ""
    Write-Output "===== IOT MONITORING APPLICATION ====="
    Write-Output ""
    Write-Output "To use the application:"
    Write-Output "1. Open your browser and go to: http://localhost:3000"
    Write-Output "2. Register a new user account"
    Write-Output "3. Log in with your credentials"
    Write-Output "4. Add IoT devices through the dashboard"
    Write-Output "5. Use MQTT to simulate device data"
    Write-Output ""
    Write-Output "===== MQTT SIMULATION ====="
    Write-Output ""
    Write-Output "To simulate IoT data:"
    Write-Output "1. Install an MQTT client like MQTT Explorer"
    Write-Output "2. Connect to localhost:1883"
    Write-Output "3. Publish to topic: device/{userId}/{deviceId}"
    Write-Output "4. Message format: {\"value\": 25.5, \"type\": \"temperature\"}"
    Write-Output ""
    Write-Output "For detailed instructions, see DOCKER-GUIDE.md"
}

# Test connection
$connected = Test-AppConnection

# Show instructions if connected
if ($connected) {
    Show-Instructions
}
else {
    Write-Output ""
    Write-Output "Please make sure Docker is running and start the application with:"
    Write-Output "cd C:\Users\hp\OneDrive\Desktop\sse"
    Write-Output "docker-compose up --build"
}