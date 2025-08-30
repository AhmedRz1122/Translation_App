const { OpenAI } = require('@langchain/openai');
const { PromptTemplate } = require('@langchain/core/prompts');

// Initialize OpenAI with LangChain
const model = new OpenAI({
  openAIApiKey: process.env.OPENAI_API_KEY,
  temperature: 0.3,
});

// Supported languages mapping
const languageMap = {
  'English': 'English',
  'Spanish': 'Spanish',
  'French': 'French',
  'German': 'German',
  'Italian': 'Italian',
  'Chinese': 'Simplified Chinese',
  'Japanese': 'Japanese',
  'Korean': 'Korean',
  'Russian': 'Russian'
};

// Translation template
const translationTemplate = `
You are an expert multilingual translator. 
Translate the following text from {sourceLang} to {targetLang}:

Text: "{text}"

Translation:`;

const promptTemplate = new PromptTemplate({
  template: translationTemplate,
  inputVariables: ["text", "sourceLang", "targetLang"],
});

async function translateWithOpenAI(text, sourceLang, targetLang) {
  try {
    const formattedPrompt = await promptTemplate.format({
      text: text,
      sourceLang: languageMap[sourceLang] || sourceLang,
      targetLang: languageMap[targetLang] || targetLang,
    });

    const translation = await model.call(formattedPrompt);
    return translation.trim();
  } catch (error) {
    console.error('OpenAI translation error:', error);
    throw error;
  }
}

module.exports = {
  translateWithOpenAI
};