const express = require('express');
const { body, validationResult } = require('express-validator');
const Device = require('../models/Device');
const { auth } = require('../middleware/auth');
const mqttClient = require('../mqtt');

const router = express.Router();

// Input validation
const deviceValidation = [
  body('name').trim().notEmpty().withMessage('Device name is required'),
  body('type').trim().notEmpty().withMessage('Device type is required')
];

// Get all devices for authenticated user
router.get('/', auth, async (req, res) => {
  try {
    const devices = await Device.find({ owner: req.user.id });
    res.json(devices);
  } catch (error) {
    console.error('Get devices error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Get single device by ID
router.get('/:id', auth, async (req, res) => {
  try {
    const device = await Device.findOne({ 
      _id: req.params.id,
      owner: req.user.id
    });
    
    if (!device) {
      return res.status(404).json({ error: 'Device not found' });
    }
    
    res.json(device);
  } catch (error) {
    console.error('Get device error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Register new device
router.post('/', auth, deviceValidation, async (req, res) => {
  // Check for validation errors
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  
  const { name, type } = req.body;
  
  try {
    // Create MQTT topic for device
    const mqttTopic = `device/${req.user.id}/${Date.now()}`;
    
    // Create new device
    const device = new Device({
      name,
      type,
      owner: req.user.id,
      mqttTopic
    });
    
    await device.save();
    
    // Subscribe to the new device's MQTT topic
    mqttClient.subscribeToDevice(mqttTopic);
    
    res.status(201).json(device);
  } catch (error) {
    console.error('Device registration error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Update device
router.put('/:id', auth, deviceValidation, async (req, res) => {
  // Check for validation errors
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  
  const { name, type, status } = req.body;
  
  try {
    // Check if device exists and belongs to user
    let device = await Device.findOne({
      _id: req.params.id,
      owner: req.user.id
    });
    
    if (!device) {
      return res.status(404).json({ error: 'Device not found' });
    }
    
    // Update device fields
    device.name = name || device.name;
    device.type = type || device.type;
    
    if (status && ['active', 'inactive', 'maintenance'].includes(status)) {
      device.status = status;
    }
    
    await device.save();
    
    res.json(device);
  } catch (error) {
    console.error('Update device error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Delete device
router.delete('/:id', auth, async (req, res) => {
  try {
    // Find and delete device
    const device = await Device.findOneAndDelete({
      _id: req.params.id,
      owner: req.user.id
    });
    
    if (!device) {
      return res.status(404).json({ error: 'Device not found' });
    }
    
    res.json({ message: 'Device removed' });
  } catch (error) {
    console.error('Delete device error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

module.exports = router;