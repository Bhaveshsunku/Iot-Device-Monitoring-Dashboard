$sourceDir = "C:\Users\hp\iot-device-monitoring"
$destinationDir = "C:\Users\hp\OneDrive\Desktop\sse"

# Create destination directory if it doesn't exist
if (-not (Test-Path $destinationDir)) {
    New-Item -ItemType Directory -Path $destinationDir -Force
    Write-Output "Created directory: $destinationDir"
}

# Create main folder structure
$folders = @(
    "docs",
    "kubernetes",
    "public",
    "public\css",
    "public\js",
    "src",
    "src\middleware",
    "src\models",
    "src\routes"
)

foreach ($folder in $folders) {
    $path = Join-Path -Path $destinationDir -ChildPath $folder
    if (-not (Test-Path $path)) {
        New-Item -ItemType Directory -Path $path
        Write-Output "Created directory: $path"
    }
}

# Copy existing files to the organized folder
Write-Output "Copying project files to organized folder..."

# Copy root files
$rootFiles = @(
    "README.md",
    "server.js",
    "Dockerfile",
    "package.json"
)
foreach ($file in $rootFiles) {
    $sourcePath = Join-Path -Path $sourceDir -ChildPath $file
    $destPath = Join-Path -Path $destinationDir -ChildPath $file
    if (Test-Path $sourcePath) {
        Copy-Item -Path $sourcePath -Destination $destPath
        Write-Output "Copied: $file"
    }
}

# Copy docs
$docFiles = Get-ChildItem -Path "$sourceDir\docs" -Filter "*.md" -ErrorAction SilentlyContinue
foreach ($file in $docFiles) {
    $destPath = Join-Path -Path $destinationDir -ChildPath "docs\$($file.Name)"
    Copy-Item -Path $file.FullName -Destination $destPath
    Write-Output "Copied: docs\$($file.Name)"
}

# Copy kubernetes files
$k8sFiles = Get-ChildItem -Path "$sourceDir\kubernetes" -Filter "*.yaml" -ErrorAction SilentlyContinue
foreach ($file in $k8sFiles) {
    $destPath = Join-Path -Path $destinationDir -ChildPath "kubernetes\$($file.Name)"
    Copy-Item -Path $file.FullName -Destination $destPath
    Write-Output "Copied: kubernetes\$($file.Name)"
}

# Copy src files
$srcFolders = @("middleware", "models", "routes")
foreach ($folder in $srcFolders) {
    $files = Get-ChildItem -Path "$sourceDir\src\$folder" -Filter "*.js" -ErrorAction SilentlyContinue
    foreach ($file in $files) {
        $destPath = Join-Path -Path $destinationDir -ChildPath "src\$folder\$($file.Name)"
        Copy-Item -Path $file.FullName -Destination $destPath
        Write-Output "Copied: src\$folder\$($file.Name)"
    }
}

# Copy mqtt.js
$mqttFile = Join-Path -Path $sourceDir -ChildPath "src\mqtt.js"
$mqttDestPath = Join-Path -Path $destinationDir -ChildPath "src\mqtt.js"
if (Test-Path $mqttFile) {
    Copy-Item -Path $mqttFile -Destination $mqttDestPath
    Write-Output "Copied: src\mqtt.js"
}

# Create .env file
$envContent = @"
PORT=3000
MONGODB_URI=mongodb://localhost:27017/iot-monitoring
JWT_SECRET=your_jwt_secret_key_here
MQTT_BROKER_URL=mqtt://localhost:1883
"@

$envPath = Join-Path -Path $destinationDir -ChildPath ".env"
$envContent | Out-File -FilePath $envPath -Encoding utf8
Write-Output "Created: .env"

# Create package.json if it doesn't exist
$packageJsonPath = Join-Path -Path $destinationDir -ChildPath "package.json"
if (-not (Test-Path $packageJsonPath)) {
    $packageJsonContent = @"
{
  "name": "iot-device-monitoring",
  "version": "1.0.0",
  "description": "A secure IoT device monitoring system",
  "main": "server.js",
  "scripts": {
    "start": "node server.js",
    "dev": "nodemon server.js",
    "test": "echo \"Error: no test specified\" && exit 1"
  },
  "dependencies": {
    "bcryptjs": "^2.4.3",
    "cors": "^2.8.5",
    "dotenv": "^16.0.3",
    "express": "^4.18.2",
    "express-validator": "^6.14.2",
    "helmet": "^6.0.1",
    "jsonwebtoken": "^9.0.0",
    "mongoose": "^7.0.1",
    "mqtt": "^4.3.7"
  },
  "devDependencies": {
    "nodemon": "^2.0.22"
  }
}
"@
    $packageJsonContent | Out-File -FilePath $packageJsonPath -Encoding utf8
    Write-Output "Created: package.json"
}

# Create server.js if it doesn't exist
$serverJsPath = Join-Path -Path $destinationDir -ChildPath "server.js"
if (-not (Test-Path $serverJsPath)) {
    $serverJsContent = @"
require('dotenv').config();
const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const helmet = require('helmet');
const path = require('path');

// Import routes
const authRoutes = require('./src/routes/auth.routes');
const deviceRoutes = require('./src/routes/device.routes');
const dataRoutes = require('./src/routes/data.routes');

// Import MQTT client
const mqttClient = require('./src/mqtt');

// Initialize Express app
const app = express();
const PORT = process.env.PORT || 3000;

// Middleware
app.use(helmet());
app.use(cors());
app.use(express.json());
app.use(express.static(path.join(__dirname, 'public')));

// Routes
app.use('/api/auth', authRoutes);
app.use('/api/devices', deviceRoutes);
app.use('/api/data', dataRoutes);

// Serve the main app
app.get('/', (req, res) => {
  res.sendFile(path.join(__dirname, 'public', 'index.html'));
});

// Connect to MongoDB
mongoose
  .connect(process.env.MONGODB_URI, {
    useNewUrlParser: true,
    useUnifiedTopology: true
  })
  .then(() => {
    console.log('Connected to MongoDB');
    
    // Start MQTT client after MongoDB connection is established
    mqttClient.connect();
    
    // Start server
    app.listen(PORT, () => {
      console.log(`Server running on port ${PORT}`);
    });
  })
  .catch(err => {
    console.error('MongoDB connection error:', err);
    process.exit(1);
  });

// Handle process termination
process.on('SIGINT', async () => {
  await mongoose.connection.close();
  mqttClient.disconnect();
  console.log('Application terminated');
  process.exit(0);
});
"@
    $serverJsContent | Out-File -FilePath $serverJsPath -Encoding utf8
    Write-Output "Created: server.js"
}

Write-Output "`nProject organization complete!`n"
Write-Output "All files have been organized into: $destinationDir"
Write-Output "You can now run the application by navigating to this folder and executing:"
Write-Output "npm install"
Write-Output "npm start"