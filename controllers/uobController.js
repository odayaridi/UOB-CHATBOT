const { askAIService } = require("../services/uobService");

exports.askQuestionController = async (req, res) => {
  try {
    const { prompt } = req.body;
    if (!prompt) return res.status(400).json({ error: 'Prompt is required' });

    const reply = await askAIService(prompt);
    res.json({ reply });
  } catch (error) {
    console.error('🔥 UOB Chatbot Error:', error);
    res.status(500).json({ error: 'AI service failed' });
  }
};
