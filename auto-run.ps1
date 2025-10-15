# IoT Project Auto-Run Script
# This script will clean up, build, start, and open your IoT project automatically.

$projectDir = "C:\Users\hp\OneDrive\Desktop\sse"
cd $projectDir

Write-Output "Stopping and removing any existing containers..."
docker-compose down

Write-Output "Removing old images (optional, for a clean build)..."
docker image prune -a -f

Write-Output "Building and starting all services with Docker Compose..."
docker-compose up --build -d

Write-Output "Waiting for the application to be ready..."
$maxAttempts = 30
$attempt = 0
$ready = $false
while ($attempt -lt $maxAttempts) {
    try {
        $response = Invoke-WebRequest -Uri "http://localhost:3000" -UseBasicParsing -TimeoutSec 3
        if ($response.StatusCode -eq 200) {
            $ready = $true
            break
        }
    } catch {}
    Start-Sleep -Seconds 2
    $attempt++
    Write-Output "Waiting for app... ($attempt/$maxAttempts)"
}

if ($ready) {
    Write-Output "Application is running! Opening in browser..."
    Start-Process "http://localhost:3000"
} else {
    Write-Output "Application did not start in time. Please check logs:"
    docker-compose logs --tail=50
}
