// final-test.js
require('dotenv').config();
const { GoogleGenerativeAI } = require("@google/generative-ai");

async function testConnection() {
  console.log("1. Checking Key...");
  if (!process.env.GEMINI_API_KEY) {
    console.error("❌ No API Key found in .env");
    return;
  }
  console.log("   Key found ending in: ..." + process.env.GEMINI_API_KEY.slice(-4));

  const genAI = new GoogleGenerativeAI(process.env.GEMINI_API_KEY);
  
  // We use this exact model name
  const model = genAI.getGenerativeModel({ model: "gemini-1.5-flash" });

  try {
    console.log("2. Sending request to Google...");
    const result = await model.generateContent("Hello, are you working?");
    const response = await result.response;
    console.log("✅ SUCCESS! Response: ", response.text());
  } catch (error) {
    console.error("❌ FAILED.");
    console.error("Error Message:", error.message);
    
    if (error.message.includes("404")) {
      console.log("\n⚠️ DIAGNOSIS: 404 means 'Region Blocked' or 'Project Mismatch'.");
      console.log("👉 SOLUTION: Ensure VPN is ON (USA/Europe) and Key matches the enabled Project.");
    }
  }
}

testConnection();