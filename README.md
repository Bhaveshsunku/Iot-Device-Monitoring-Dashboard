# IoT Device Monitoring System

A secure IoT device monitoring system that allows users to register, authenticate, manage IoT devices, and visualize sensor data. This project demonstrates a complete DevOps lifecycle from requirements to Kubernetes deployment.

## Features

- **User Management**: Secure registration and authentication using JWT
- **Device Management**: Add, monitor and control IoT devices
- **Sensor Data**: Collect and visualize sensor data in real-time
- **MQTT Integration**: Communication with IoT devices via MQTT protocol
- **Security**: Input validation, data sanitization, and secure authentication
- **Containerized**: Ready to deploy with Docker
- **Kubernetes Ready**: Complete manifests for orchestration

## Project Structure

```
iot-device-monitoring/
├── docs/                    # Documentation
│   ├── AgileSprintPlan.md   # Agile planning artifacts
│   ├── KubernetesDeployment.md # Deployment guide
│   ├── ProjectSummary.md    # Full project overview
│   ├── SRS.md               # Software Requirements Specification
│   ├── SecurityAnalysis.md  # Threat model and security analysis
│   ├── SecurityRefactoring.md # Security improvements
│   ├── SystemDesign.md      # System architecture and data flow
│   └── TestCases.md         # Test cases
├── kubernetes/              # Kubernetes manifests
│   ├── app-deployment.yaml
│   ├── app-secrets.yaml
│   ├── app-service.yaml
│   ├── mongodb-deployment.yaml
│   ├── mongodb-service.yaml
│   ├── mosquitto-config.yaml
│   ├── mosquitto-deployment.yaml
│   └── mosquitto-service.yaml
├── public/                  # Frontend assets
├── src/                     # Backend source code
│   ├── middleware/          # Express middleware
│   ├── models/              # Mongoose models
│   ├── routes/              # API routes
│   └── mqtt.js              # MQTT client
├── .env.example             # Environment variables template
├── Dockerfile               # Docker build configuration
├── package.json             # Node.js dependencies
└── server.js                # Main application entry point
```

## DevOps Lifecycle Implementation

This project demonstrates a complete DevOps lifecycle:

1. **Requirements Analysis** - SRS document with functional/non-functional requirements
2. **Agile Planning** - User stories and sprint planning
3. **System Design** - Data Flow Diagram and architecture design
4. **Security Analysis** - STRIDE threat model and attack tree
5. **Test Case Design** - Functional, security, and negative test cases
6. **Application Development** - Full-stack implementation
7. **Containerization** - Dockerfile for application packaging
8. **Kubernetes Deployment** - Manifests for orchestration
9. **Code Refactoring** - Security improvements implementation

## Technologies Used

- **Backend**: Node.js, Express
- **Database**: MongoDB
- **Communication**: MQTT (Mosquitto)
- **Authentication**: JWT, bcrypt
- **Containerization**: Docker
- **Orchestration**: Kubernetes
- **Security**: Express-validator, helmet

## Getting Started

### Prerequisites

- Node.js and npm
- Docker
- Kubernetes (kind, minikube, or a managed K8s service)
- MongoDB (local or containerized)
- MQTT Broker (local or containerized)

### Local Development

1. Clone the repository
2. Install dependencies:
   ```
   npm install
   ```
3. Set up environment variables (copy `.env.example` to `.env` and edit)
4. Start the application:
   ```
   npm start
   ```

### Docker Deployment

Build and run the Docker container:

```bash
docker build -t iot-monitoring:latest .
docker run -p 3000:3000 --env-file .env iot-monitoring:latest
```

### Kubernetes Deployment

See detailed instructions in [docs/KubernetesDeployment.md](docs/KubernetesDeployment.md)

Quick start:

```bash
# Load image to kind cluster (skip for minikube)
kind load docker-image iot-monitoring:latest

# Apply all Kubernetes manifests
kubectl apply -f kubernetes/
```

## Security Features

- JWT authentication for API protection
- Password hashing with bcrypt
- Input validation and sanitization against XSS/injections
- Parameter validation for MongoDB ObjectIds
- Security logging and audit trails

## Documentation

For more detailed information, please refer to the following documentation:

- [Project Summary](docs/ProjectSummary.md) - Complete DevOps lifecycle overview
- [Kubernetes Deployment Guide](docs/KubernetesDeployment.md) - How to deploy in Kubernetes
- [Security Improvements](docs/SecurityRefactoring.md) - Code refactoring for security

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Acknowledgments

- This project was created as a demonstration of DevOps practices
- Built with security and best practices in mind