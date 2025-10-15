const { body, validationResult, param } = require('express-validator');
const mongoose = require('mongoose');

// Custom validation and sanitization
const deviceValidationRules = [
  body('name')
    .trim()
    .notEmpty().withMessage('Device name is required')
    .isLength({ min: 2, max: 50 }).withMessage('Device name must be between 2 and 50 characters')
    .matches(/^[A-Za-z0-9\s\-_]+$/).withMessage('Device name can only contain alphanumeric characters, spaces, hyphens, and underscores')
    .escape(),
    
  body('type')
    .trim()
    .notEmpty().withMessage('Device type is required')
    .isIn(['temperature', 'humidity', 'motion', 'light', 'other']).withMessage('Invalid device type')
    .escape()
];

// Data validation rules
const sensorDataValidationRules = [
  body('value')
    .notEmpty().withMessage('Sensor value is required')
    .isNumeric().withMessage('Sensor value must be a number')
    .toFloat(),
    
  body('timestamp')
    .optional()
    .isISO8601().withMessage('Timestamp must be a valid ISO date string')
    .toDate()
];

// User validation rules
const userValidationRules = [
  body('email')
    .trim()
    .notEmpty().withMessage('Email is required')
    .isEmail().withMessage('Must be a valid email address')
    .normalizeEmail(),
    
  body('password')
    .isLength({ min: 8 }).withMessage('Password must be at least 8 characters long')
    .matches(/^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}$/)
    .withMessage('Password must contain at least one uppercase letter, one lowercase letter, one number, and one special character')
];

// Device ID validation 
const deviceIdValidation = [
  param('id')
    .notEmpty().withMessage('Device ID is required')
    .custom(value => {
      if (!mongoose.Types.ObjectId.isValid(value)) {
        throw new Error('Invalid device ID format');
      }
      return true;
    })
];

// Validation middleware
const validate = (req, res, next) => {
  const errors = validationResult(req);
  if (!errors.isEmpty()) {
    // Add logging for security monitoring
    console.log(`Validation failed: ${req.originalUrl}`, {
      errors: errors.array(),
      body: req.body,
      ip: req.ip,
      userId: req.user?.id || 'unauthenticated'
    });
    
    return res.status(400).json({
      errors: errors.array()
    });
  }
  next();
};

module.exports = {
  deviceValidationRules,
  deviceIdValidation,
  sensorDataValidationRules,
  userValidationRules,
  validate
};