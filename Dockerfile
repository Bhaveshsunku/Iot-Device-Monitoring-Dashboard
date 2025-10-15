# Use Node.js LTS version as the base image
FROM node:18-alpine

# Set the working directory in the container
WORKDIR /app

# Copy package.json and package-lock.json
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy the rest of the application code
COPY . .

# Create .env file with default configuration
RUN echo "PORT=3000" > .env && \
    echo "MONGO_URI=mongodb://mongo:27017/iot-monitoring" >> .env && \
    echo "JWT_SECRET=your_jwt_secret_change_in_production" >> .env && \
    echo "MQTT_BROKER=mqtt://mosquitto:1883" >> .env

# Expose the port the app will run on
EXPOSE 3000

# Command to run the application
CMD ["node", "server.js"]