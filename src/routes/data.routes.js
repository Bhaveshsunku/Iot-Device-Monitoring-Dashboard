const express = require('express');
const { query, validationResult } = require('express-validator');
const SensorData = require('../models/SensorData');
const Device = require('../models/Device');
const { auth } = require('../middleware/auth');

const router = express.Router();

// Get sensor data for a specific device
router.get('/device/:deviceId', auth, [
  query('limit').optional().isInt({ min: 1, max: 1000 }).toInt(),
  query('from').optional().isISO8601(),
  query('to').optional().isISO8601()
], async (req, res) => {
  // Check for validation errors
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  
  const { deviceId } = req.params;
  const limit = req.query.limit || 100;
  const from = req.query.from ? new Date(req.query.from) : undefined;
  const to = req.query.to ? new Date(req.query.to) : undefined;
  
  try {
    // Verify device belongs to user
    const device = await Device.findOne({ 
      _id: deviceId,
      owner: req.user.id
    });
    
    if (!device) {
      return res.status(404).json({ error: 'Device not found' });
    }
    
    // Build query
    const query = { deviceId: device._id };
    
    if (from || to) {
      query.timestamp = {};
      if (from) query.timestamp.$gte = from;
      if (to) query.timestamp.$lte = to;
    }
    
    // Get sensor data
    const data = await SensorData.find(query)
      .sort({ timestamp: -1 })
      .limit(limit);
    
    res.json(data);
  } catch (error) {
    console.error('Get sensor data error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Get latest sensor data for all user devices
router.get('/latest', auth, async (req, res) => {
  try {
    // Get all user devices
    const devices = await Device.find({ owner: req.user.id });
    
    if (!devices.length) {
      return res.json([]);
    }
    
    // Get latest data for each device
    const latestData = await Promise.all(
      devices.map(async (device) => {
        const data = await SensorData.findOne({ deviceId: device._id })
          .sort({ timestamp: -1 })
          .limit(1);
          
        return {
          device: {
            id: device._id,
            name: device.name,
            type: device.type,
            status: device.status
          },
          latestData: data || null
        };
      })
    );
    
    res.json(latestData);
  } catch (error) {
    console.error('Get latest data error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

// Get sensor data statistics
router.get('/stats/device/:deviceId', auth, [
  query('from').optional().isISO8601(),
  query('to').optional().isISO8601()
], async (req, res) => {
  // Check for validation errors
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    return res.status(400).json({ errors: errors.array() });
  }
  
  const { deviceId } = req.params;
  const from = req.query.from ? new Date(req.query.from) : new Date(Date.now() - 24 * 60 * 60 * 1000);
  const to = req.query.to ? new Date(req.query.to) : new Date();
  
  try {
    // Verify device belongs to user
    const device = await Device.findOne({ 
      _id: deviceId,
      owner: req.user.id
    });
    
    if (!device) {
      return res.status(404).json({ error: 'Device not found' });
    }
    
    // Get data statistics
    const stats = await SensorData.aggregate([
      {
        $match: {
          deviceId: device._id,
          timestamp: { $gte: from, $lte: to }
        }
      },
      {
        $group: {
          _id: '$type',
          count: { $sum: 1 },
          min: { $min: '$value' },
          max: { $max: '$value' },
          avg: { $avg: '$value' }
        }
      }
    ]);
    
    res.json(stats);
  } catch (error) {
    console.error('Get data statistics error:', error);
    res.status(500).json({ error: 'Server error' });
  }
});

module.exports = router;