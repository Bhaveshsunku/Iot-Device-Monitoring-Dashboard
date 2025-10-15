# Running the IoT Device Monitoring Application in Kubernetes

This guide explains how to deploy and run the IoT Device Monitoring application in a local Kubernetes cluster.

## Prerequisites

- Docker Desktop installed and running
- kubectl installed
- kind (Kubernetes in Docker) or minikube installed
- Node.js and npm (for local development only)

## Deployment Steps

### 1. Clone the Repository (if applicable)

```bash
git clone https://github.com/your-username/iot-device-monitoring.git
cd iot-device-monitoring
```

### 2. Build the Docker Image

```bash
docker build -t iot-monitoring:latest .
```

### 3. Load the Image into Kind Cluster (Skip for minikube)

```bash
kind load docker-image iot-monitoring:latest
```

### 4. Apply Kubernetes Manifests

Apply all Kubernetes configuration files:

```bash
kubectl apply -f kubernetes/app-secrets.yaml
kubectl apply -f kubernetes/mosquitto-config.yaml
kubectl apply -f kubernetes/mosquitto-deployment.yaml
kubectl apply -f kubernetes/mosquitto-service.yaml
kubectl apply -f kubernetes/mongodb-deployment.yaml
kubectl apply -f kubernetes/mongodb-service.yaml
kubectl apply -f kubernetes/app-deployment.yaml
kubectl apply -f kubernetes/app-service.yaml
```

### 5. Verify the Deployment

Check if all pods are running:

```bash
kubectl get pods
```

Check services:

```bash
kubectl get services
```

### 6. Access the Application

The application is exposed as a NodePort service on port 30000:

- For minikube: Run `minikube ip` to get the cluster IP, then access `http://<minikube-ip>:30000`
- For kind: Access `http://localhost:30000`

### 7. Application Testing

Once the application is running, you can:

1. Register a new user account
2. Log in with the registered credentials
3. Add IoT devices for monitoring
4. View sensor data from connected devices

## Kubernetes Architecture

The application runs with the following components in Kubernetes:

1. **IoT Monitoring App**: The main Node.js application
   - Deployment: 1 replica
   - Service: NodePort exposing port 30000

2. **MongoDB Database**: Persistent storage for user, device, and sensor data
   - Deployment: 1 replica
   - Service: ClusterIP for internal communication
   - PersistentVolumeClaim: For data persistence

3. **Mosquitto MQTT Broker**: Message broker for IoT device communication
   - Deployment: 1 replica
   - Service: ClusterIP for internal communication
   - ConfigMap: Contains MQTT broker configuration

## Troubleshooting

If you encounter issues:

1. **Pods not starting**: Check pod status and logs
   ```bash
   kubectl describe pod <pod-name>
   kubectl logs <pod-name>
   ```

2. **Application connectivity issues**: Verify services are properly exposed
   ```bash
   kubectl get services
   ```

3. **MongoDB connection errors**: Check if MongoDB pod is running
   ```bash
   kubectl get pods -l app=mongodb
   ```

4. **MQTT connection issues**: Verify Mosquitto broker is running
   ```bash
   kubectl get pods -l app=mosquitto
   ```

## Security Features

The application includes several security features:

1. JWT authentication for API endpoints
2. Password hashing using bcrypt
3. Input validation and sanitization
4. Secure MQTT communication
5. Kubernetes Secrets for sensitive data

## Cleanup

To remove the deployment:

```bash
kubectl delete -f kubernetes/
```