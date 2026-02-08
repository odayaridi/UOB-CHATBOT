const pool = require('../database/connection');
const Groq = require("groq-sdk");

// Initialize Groq Client
const groq = new Groq({ apiKey: process.env.GROQ_API_KEY });

exports.getFAQsService = async () => {
  try {
    const [rows] = await pool.query("SELECT question, answer FROM uob_faqs");
    return rows;
  } catch (error) {
    console.error("Database Error:", error);
    return [];
  }
};

exports.buildSystemPromptService = async () => {
  const faqs = await exports.getFAQsService();

  const faqText = faqs.length > 0
    ? faqs.map(f => `- Q: ${f.question}\n  A: ${f.answer}`).join('\n')
    : "No specific FAQs available.";

  return `
You are an AI assistant for the University of Balamand (UOB).

KNOWN QUESTIONS AND ANSWERS:
${faqText}

- Answer strictly based on the context provided above.
- If the answer is not in the list, answer politely using general knowledge about UOB.
- Keep responses short, clear, and helpful.
`;
};

exports.askAIService = async (userPrompt) => {
  try {
    const systemPrompt = await exports.buildSystemPromptService();

    const response = await groq.chat.completions.create({
      model: "llama-3.3-70b-versatile",  
      messages: [
        { role: "system", content: systemPrompt },
        { role: "user", content: userPrompt }
      ],
      max_tokens: 500
    });

    return response.choices[0].message.content;

  } catch (error) {
    console.error("Groq Service Error:", error);
    throw new Error("AI Service failed to generate response");
  }
};

