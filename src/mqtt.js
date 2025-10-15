const mqtt = require('mqtt');
const SensorData = require('./models/SensorData');
const Device = require('./models/Device');

// MQTT client configuration
const MQTT_BROKER = process.env.MQTT_BROKER || 'mqtt://localhost:1883';
const MQTT_OPTIONS = {
  clientId: `iot_monitor_${Math.random().toString(16).substr(2, 8)}`,
  clean: true
};

let client;

// Connect to MQTT broker
const connect = () => {
  try {
    client = mqtt.connect(MQTT_BROKER, MQTT_OPTIONS);
    
    client.on('connect', () => {
      console.log('Connected to MQTT broker');
      subscribeToTopics();
    });
    
    client.on('error', (error) => {
      console.error('MQTT connection error:', error);
    });
    
    client.on('offline', () => {
      console.log('MQTT client offline');
    });
    
    client.on('reconnect', () => {
      console.log('Reconnecting to MQTT broker');
    });
    
    client.on('message', handleMessage);
    
  } catch (error) {
    console.error('MQTT client setup error:', error);
  }
};

// Subscribe to all device topics
const subscribeToTopics = async () => {
  try {
    // Get all device topics from database
    const devices = await Device.find({}, 'mqttTopic');
    
    if (devices && devices.length > 0) {
      devices.forEach(device => {
        client.subscribe(device.mqttTopic, (err) => {
          if (!err) {
            console.log(`Subscribed to topic: ${device.mqttTopic}`);
          } else {
            console.error(`Error subscribing to ${device.mqttTopic}:`, err);
          }
        });
      });
    }
    
    // Also subscribe to device registration topic
    client.subscribe('device/register', (err) => {
      if (!err) {
        console.log('Subscribed to device/register topic');
      }
    });
    
  } catch (error) {
    console.error('Error subscribing to topics:', error);
  }
};

// Handle incoming MQTT messages
const handleMessage = async (topic, message) => {
  try {
    console.log(`Received message on topic: ${topic}`);
    const messageString = message.toString();
    
    // Handle device registration
    if (topic === 'device/register') {
      // Device registration logic
      console.log('Device registration request:', messageString);
      return;
    }
    
    // Handle sensor data
    const device = await Device.findOne({ mqttTopic: topic });
    
    if (!device) {
      console.error(`No device found for topic: ${topic}`);
      return;
    }
    
    // Update device last active timestamp
    await Device.findByIdAndUpdate(device._id, { lastActive: new Date() });
    
    // Parse message as JSON
    const data = JSON.parse(messageString);
    
    // Save sensor data to database
    const sensorData = new SensorData({
      deviceId: device._id,
      type: data.type,
      value: data.value,
      unit: data.unit,
      timestamp: data.timestamp || new Date()
    });
    
    await sensorData.save();
    console.log(`Saved sensor data for device: ${device.name}`);
    
  } catch (error) {
    console.error('Error handling MQTT message:', error);
  }
};

// Add a new device topic subscription
const subscribeToDevice = (topic) => {
  if (client && client.connected) {
    client.subscribe(topic, (err) => {
      if (!err) {
        console.log(`Subscribed to new device topic: ${topic}`);
      } else {
        console.error(`Error subscribing to ${topic}:`, err);
      }
    });
  }
};

// Publish a message to a topic
const publishMessage = (topic, message) => {
  if (client && client.connected) {
    client.publish(topic, message, { qos: 1, retain: false }, (err) => {
      if (err) {
        console.error(`Error publishing to ${topic}:`, err);
      }
    });
  }
};

module.exports = {
  connect,
  subscribeToDevice,
  publishMessage
};