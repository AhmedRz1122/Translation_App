const express = require('express');
const router = express.Router();
const { translateText } = require('./translationController');

router.post('/translate', translateText);

module.exports = router;