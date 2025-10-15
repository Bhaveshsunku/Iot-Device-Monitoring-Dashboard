const mqtt = require('mqtt');

// Usage: node scripts/publish-sample.js <topic> <type> <value> <unit>
// Example: node scripts/publish-sample.js device/test temperature 23.5 C

const MQTT_BROKER = process.env.MQTT_BROKER || 'mqtt://localhost:1883';
const client = mqtt.connect(MQTT_BROKER);

const args = process.argv.slice(2);
const topic = args[0] || 'device/test';
const type = args[1] || 'temperature';
const value = parseFloat(args[2]) || 22.5;
const unit = args[3] || 'C';

client.on('connect', () => {
  console.log(`Connected to ${MQTT_BROKER}`);

  const message = JSON.stringify({
    type,
    value,
    unit,
    timestamp: new Date().toISOString()
  });

  client.publish(topic, message, { qos: 1 }, (err) => {
    if (err) console.error('Publish error:', err);
    else console.log(`Published to ${topic}: ${message}`);
    client.end();
  });
});

client.on('error', (err) => {
  console.error('MQTT client error:', err);
  client.end();
});
