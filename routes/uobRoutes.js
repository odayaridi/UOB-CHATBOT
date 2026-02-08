const express = require('express');
const { askQuestionController } = require('../controllers/uobController');
const router = express.Router();


router.post('/ask', askQuestionController);

module.exports = router;
