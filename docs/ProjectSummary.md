# IoT Device Monitoring System - DevOps Lifecycle Project

This document provides a comprehensive summary of the IoT Device Monitoring System project, highlighting each phase of the DevOps lifecycle that was implemented.

## Table of Contents
1. [Project Overview](#project-overview)
2. [DevOps Lifecycle Implementation](#devops-lifecycle-implementation)
   - [Requirements Analysis](#1-requirements-analysis)
   - [Agile Planning](#2-agile-planning)
   - [System Design](#3-system-design)
   - [Security Analysis](#4-security-analysis)
   - [Test Case Design](#5-test-case-design)
   - [Application Development](#6-application-development)
   - [Containerization](#7-containerization)
   - [Kubernetes Deployment](#8-kubernetes-deployment)
   - [Code Refactoring](#9-code-refactoring)
3. [Key Learning Outcomes](#key-learning-outcomes)
4. [Project Files Overview](#project-files-overview)
5. [Running the Application](#running-the-application)

## Project Overview

The IoT Device Monitoring System is a web-based application designed to collect, store, and display sensor data from IoT devices. The system includes user authentication, device management, and real-time data visualization features. The project demonstrates a complete DevOps lifecycle from requirements gathering to deployment in Kubernetes.

## DevOps Lifecycle Implementation

### 1. Requirements Analysis

**Output:** Software Requirements Specification (SRS) document

**Key Components:**
- Functional Requirements:
  - User registration and authentication
  - IoT device management
  - Sensor data collection and storage
  - Data visualization
  
- Non-Functional Requirements:
  - Security features
  - Scalability considerations
  - Performance metrics

**Location:** `docs/SRS.md`

### 2. Agile Planning

**Output:** User stories and sprint planning document

**Key Components:**
- User stories with acceptance criteria
- Story point estimation
- Sprint plan with 2-week iterations
- Prioritized backlog

**Location:** `docs/AgileSprintPlan.md`

### 3. System Design

**Output:** Data Flow Diagram (DFD) and System Architecture 

**Key Components:**
- Component interactions
- Data flow between user, application, database, and IoT devices
- API endpoints design
- Database schema

**Location:** `docs/SystemDesign.md`

### 4. Security Analysis

**Output:** STRIDE threat model and attack tree

**Key Components:**
- Identification of security threats using STRIDE methodology
- Attack vectors analysis
- Risk assessment
- Mitigation strategies

**Location:** `docs/SecurityAnalysis.md`

### 5. Test Case Design

**Output:** Comprehensive test cases document

**Key Components:**
- Functional test cases
- Security test cases
- Performance test cases
- Negative test scenarios

**Location:** `docs/TestCases.md`

### 6. Application Development

**Output:** Full application codebase

**Key Components:**
- Node.js Express backend with RESTful API
- MongoDB data storage
- MQTT integration for IoT communication
- Authentication system using JWT
- Frontend interface with HTML, CSS, and JavaScript

**Key Files:**
- `server.js` - Main application entry point
- `src/models/` - Database schemas
- `src/routes/` - API endpoints
- `src/middleware/` - Authentication and validation
- `src/mqtt.js` - MQTT client integration
- `public/` - Frontend assets

### 7. Containerization

**Output:** Dockerfile for containerizing the application

**Key Components:**
- Multi-stage build process
- Node.js runtime environment
- Proper dependency management
- Security best practices

**Location:** `Dockerfile`

### 8. Kubernetes Deployment

**Output:** Kubernetes manifest files for deployment

**Key Components:**
- Application deployment configuration
- MongoDB deployment and service
- MQTT broker deployment and service
- ConfigMaps and Secrets for configuration
- Service definitions for networking

**Location:** `kubernetes/`

### 9. Code Refactoring

**Output:** Enhanced input validation and security improvements

**Key Components:**
- Centralized validation middleware
- Input sanitization for XSS prevention
- Parameter validation rules
- Security logging and auditing

**Key Files:**
- `src/middleware/validation.js` - Input validation middleware
- `docs/SecurityRefactoring.md` - Documentation of improvements

## Key Learning Outcomes

Through this project, the following DevOps practices and skills were demonstrated:

1. **Requirements Engineering**: Translating business needs into technical requirements
2. **Agile Methodologies**: Planning and organizing work using agile principles
3. **Security by Design**: Incorporating security analysis early in development
4. **Test-Driven Approach**: Creating test cases based on requirements
5. **Containerization**: Building efficient and secure Docker containers
6. **Kubernetes Orchestration**: Deploying microservices in Kubernetes
7. **Continuous Improvement**: Refactoring code for better security and quality

## Project Files Overview

```
iot-device-monitoring/
├── docs/
│   ├── AgileSprintPlan.md
│   ├── KubernetesDeployment.md
│   ├── SRS.md
│   ├── SecurityAnalysis.md
│   ├── SecurityRefactoring.md
│   ├── SystemDesign.md
│   └── TestCases.md
├── kubernetes/
│   ├── app-deployment.yaml
│   ├── app-secrets.yaml
│   ├── app-service.yaml
│   ├── mongodb-deployment.yaml
│   ├── mongodb-service.yaml
│   ├── mosquitto-config.yaml
│   ├── mosquitto-deployment.yaml
│   └── mosquitto-service.yaml
├── public/
│   ├── css/
│   ├── js/
│   └── index.html
├── src/
│   ├── middleware/
│   │   ├── auth.js
│   │   └── validation.js
│   ├── models/
│   │   ├── Device.js
│   │   ├── SensorData.js
│   │   └── User.js
│   ├── routes/
│   │   ├── auth.routes.js
│   │   ├── data.routes.js
│   │   └── device.routes.js
│   └── mqtt.js
├── .env
├── Dockerfile
├── package.json
└── server.js
```

## Running the Application

For detailed instructions on running the application in Kubernetes, please refer to the `docs/KubernetesDeployment.md` file.

### Quick Start

1. **Build the Docker image:**
   ```bash
   docker build -t iot-monitoring:latest .
   ```

2. **Load the image to Kind cluster:**
   ```bash
   kind load docker-image iot-monitoring:latest
   ```

3. **Apply Kubernetes manifests:**
   ```bash
   kubectl apply -f kubernetes/
   ```

4. **Access the application:**
   ```bash
   # Get the NodePort service URL
   kubectl get services
   ```

   Then navigate to `http://localhost:30000` in your browser.

---

This project demonstrates the complete DevOps lifecycle for a secure IoT monitoring application, from requirements to deployment, with security integrated throughout the process.