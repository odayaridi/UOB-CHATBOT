require('dotenv').config();
const { GoogleGenerativeAI } = require("@google/generative-ai");

async function checkAvailableModels() {
  const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
  
  try {
    console.log("🔍 Asking Google for available models...");
    // This connects to the generic endpoint, not a specific model
    const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" }); 
    
    // We use the underlying API client to list models
    const fetchedModels = await fetch(`https://generativelanguage.googleapis.com/v1beta/models?key=${process.env.GEMINI_API_KEY}`);
    const data = await fetchedModels.json();

    if (data.error) {
        console.error(" API Error:", data.error.message);
        console.log("👉 If the error is '404' or 'Region', your VPN is NOT working.");
    } else if (data.models) {
        console.log("✅ Connection Successful! Here are your available models:");
        data.models.forEach(m => console.log(` - ${m.name.replace('models/', '')}`));
    } else {
        console.log("⚠️ No models found. Strange response:", data);
    }

  } catch (error) {
    console.error("❌ Network Error:", error.message);
  }
}

checkAvailableModels();