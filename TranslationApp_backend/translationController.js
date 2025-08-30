const { translateWithOpenAI } = require('./openaiService');

exports.translateText = async (req, res) => {
  try {
    const { text, sourceLang, targetLang } = req.body;
    
    if (!text || !sourceLang || !targetLang) {
      return res.status(400).json({ error: 'Missing required parameters' });
    }

    const translation = await translateWithOpenAI(text, sourceLang, targetLang);
    res.json({ translation });
    console.log('Translation:', translation);
  } catch (error) {
    console.error('Translation error:', error);
    res.status(500).json({ 
      error: 'Translation failed', 
      details: error.message 
    });
  }
};