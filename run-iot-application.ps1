$projectDir = "C:\Users\hp\OneDrive\Desktop\sse"

Write-Output "===== IoT Device Monitoring System ====="
Write-Output "This script will help you run the IoT monitoring application"
Write-Output ""

# Check if we're in the right directory
if (-not (Test-Path $projectDir)) {
    Write-Output "Error: Project directory not found at $projectDir"
    Write-Output "Please run the organize-iot-project.ps1 script first"
    exit 1
}

# Navigate to the project directory
Set-Location $projectDir
Write-Output "Setting working directory to: $projectDir"

# Check if Node.js is installed
try {
    $nodeVersion = node -v
    Write-Output "Node.js version: $nodeVersion"
} catch {
    Write-Output "Error: Node.js is not installed or not in PATH"
    Write-Output "Please install Node.js from https://nodejs.org/"
    exit 1
}

# Check if MongoDB is running
$mongoRunning = $false
try {
    # Try to connect to MongoDB
    $mongoStatus = mongo --eval "db.serverStatus()" 2>$null
    if ($mongoStatus -match "connection") {
        $mongoRunning = $true
        Write-Output "MongoDB is running"
    }
} catch {
    Write-Output "MongoDB is not running or not installed"
    Write-Output "You need to start MongoDB before running this application"
    Write-Output "Instructions:"
    Write-Output "1. Install MongoDB from https://www.mongodb.com/try/download/community"
    Write-Output "2. Start MongoDB service"
    Write-Output "   - Windows Service: Start-Service MongoDB"
    Write-Output "   - Or run: mongod --dbpath=C:\data\db"
}

# Install dependencies
Write-Output "`nInstalling dependencies..."
npm install

# Options menu
function Show-Menu {
    Write-Output "`n===== IoT Device Monitoring - Options ====="
    Write-Output "1. Start application"
    Write-Output "2. Start application in development mode (nodemon)"
    Write-Output "3. Build Docker container"
    Write-Output "4. Deploy to Kubernetes (kind/minikube)"
    Write-Output "5. View documentation"
    Write-Output "6. Exit"
    Write-Output "==========================================="
}

function View-Documentation {
    Write-Output "`n===== Documentation Menu ====="
    Write-Output "1. Project Summary"
    Write-Output "2. Kubernetes Deployment Guide"
    Write-Output "3. Security Refactoring"
    Write-Output "4. Back to main menu"
    
    $docChoice = Read-Host "Select option"
    
    switch ($docChoice) {
        "1" {
            Write-Output "`n===== Project Summary ====="
            Get-Content -Path "docs\ProjectSummary.md" -Raw
            Write-Output "`nPress Enter to continue..."
            Read-Host
        }
        "2" {
            Write-Output "`n===== Kubernetes Deployment Guide ====="
            Get-Content -Path "docs\KubernetesDeployment.md" -Raw
            Write-Output "`nPress Enter to continue..."
            Read-Host
        }
        "3" {
            Write-Output "`n===== Security Refactoring ====="
            Get-Content -Path "docs\SecurityRefactoring.md" -Raw
            Write-Output "`nPress Enter to continue..."
            Read-Host
        }
        "4" {
            return
        }
        default {
            Write-Output "Invalid option"
        }
    }
    View-Documentation
}

# Main menu loop
do {
    Show-Menu
    $choice = Read-Host "Select option"
    
    switch ($choice) {
        "1" {
            Write-Output "`nStarting IoT Device Monitoring application..."
            Write-Output "Press Ctrl+C to stop"
            npm start
        }
        "2" {
            Write-Output "`nStarting IoT Device Monitoring in development mode..."
            Write-Output "Press Ctrl+C to stop"
            npx nodemon server.js
        }
        "3" {
            Write-Output "`nBuilding Docker container..."
            docker build -t iot-monitoring:latest .
            Write-Output "`nDocker container built. You can run it with:"
            Write-Output "docker run -p 3000:3000 --env-file .env iot-monitoring:latest"
        }
        "4" {
            Write-Output "`n===== Kubernetes Deployment ====="
            Write-Output "1. Deploy to kind"
            Write-Output "2. Deploy to minikube"
            Write-Output "3. Back to main menu"
            
            $k8sChoice = Read-Host "Select option"
            
            switch ($k8sChoice) {
                "1" {
                    Write-Output "`nDeploying to kind..."
                    Write-Output "Building Docker image..."
                    docker build -t iot-monitoring:latest .
                    
                    Write-Output "Loading image to kind cluster..."
                    kind load docker-image iot-monitoring:latest
                    
                    Write-Output "Applying Kubernetes manifests..."
                    kubectl apply -f kubernetes/
                    
                    Write-Output "`nDeployment complete. Check status with:"
                    Write-Output "kubectl get pods"
                    Write-Output "kubectl get services"
                }
                "2" {
                    Write-Output "`nDeploying to minikube..."
                    Write-Output "Building Docker image in minikube..."
                    minikube image build -t iot-monitoring:latest .
                    
                    Write-Output "Applying Kubernetes manifests..."
                    kubectl apply -f kubernetes/
                    
                    Write-Output "`nDeployment complete. Check status with:"
                    Write-Output "kubectl get pods"
                    Write-Output "kubectl get services"
                    
                    Write-Output "`nAccess the application with:"
                    Write-Output "minikube service app-service --url"
                }
                "3" {
                    # Just go back to main menu
                }
                default {
                    Write-Output "Invalid option"
                }
            }
        }
        "5" {
            View-Documentation
        }
        "6" {
            Write-Output "`nExiting..."
            exit 0
        }
        default {
            Write-Output "Invalid option"
        }
    }
} while ($true)