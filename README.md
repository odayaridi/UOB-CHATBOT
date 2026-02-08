# UOB Chatbot - University of Balamand AI Assistant

A Server-Side Rendered (SSR) AI-powered chatbot website designed to assist University of Balamand students and prospective applicants with instant answers to registration queries, academic information, course details, and general university questions.

---

## 🎯 Overview

The UOB Chatbot is an intelligent conversational assistant built to provide 24/7 support for the University of Balamand community. It leverages natural language processing to understand user queries and delivers accurate, contextual responses about university services, course information, faculty details, and campus facilities.

**Key Benefits:**
- **Instant Responses**: Get immediate answers to common university questions
- **Always Available**: 24/7 assistance for students and prospective applicants
- **SEO Optimized**: Server-side rendering ensures fast loading and search engine visibility
- **Comprehensive Knowledge**: Covers 100+ FAQs about courses, instructors, facilities, and procedures

---

## ✨ Key Features

### Intelligent Query Processing
- Natural language understanding for flexible question formats
- Fuzzy matching for typos and variations in questions
- Context-aware responses based on user intent

### Comprehensive Knowledge Base
- **Academic Information**: Course details, instructors by campus, prerequisites
- **Campus Services**: Moodle, SIS portal, library, sports facilities
- **Administrative Procedures**: Registration, transcripts, tuition payment, scholarships
- **Contact Information**: Department contacts, office hours, email addresses
- **Student Life**: Clubs, housing, transportation, dining options

### Technical Features
- **Server-Side Rendering (SSR)**: Fast initial page loads and improved SEO
- **Responsive Design**: Works seamlessly on desktop, tablet, and mobile devices
- **Database-Driven**: MariaDB backend with 100+ pre-loaded FAQs
- **Real-time Processing**: Instant query matching and response delivery

---

## 🛠 Technology Stack

### Frontend
| Technology | Purpose |
|------------|---------|
| **EJS (Embedded JavaScript)** | Server-side templating engine for dynamic HTML |
| **HTML5/CSS3** | Modern, semantic markup and responsive styling |
| **JavaScript** | Client-side interactivity and form handling |

### Backend
| Technology | Purpose |
|------------|---------|
| **Node.js** | JavaScript runtime for server-side execution |
| **Express.js** | Web application framework for SSR and routing |
| **MariaDB** | Relational database for FAQ storage and management |
| **Natural** | Natural language processing library for text analysis |

### Additional Libraries
| Library | Purpose |
|---------|---------|
| **dotenv** | Environment variable management |
| **mysql2** | MariaDB database driver |
| **body-parser** | Request body parsing middleware |

---

## 📦 Prerequisites

Before you begin, ensure you have the following installed:

- **Node.js** v14 or higher ([Download](https://nodejs.org/))
- **npm** (comes with Node.js)
- **MariaDB** 10.4+ or MySQL 8.0+ ([Download MariaDB](https://mariadb.org/download/))
- **Git** (for version control)

---

## 🚀 Installation

### 1. Clone the Repository

```bash
git clone https://github.com/odayaridi/UOB-CHATBOT.git
cd UOB-CHATBOT
```

### 2. Install Dependencies
```bash
npm install
```
---
## 🏃 Running the Application

### Development Mode

```bash
npm run dev
```

or

```bash
node server.js
```

The application will start on `http://localhost:3003`

### View in Browser

Open your web browser and navigate to:
```
http://localhost:3003/chatbot
```

---

## 📚 Project Structure

```
UOB-CHATBOT/
│
├── controllers/
│   └── uobController.js          # Request handlers and business logic
│
├── database/
│   └── uob_chatbot.sql           # Database schema and seed data
│
├── ejs/
│   ├── chatbot.ejs               # Main chatbot interface template
│   └── notfound.ejs              # 404 error page template
│
├── public/
│   ├── BalamandLogo.png          # University logo asset
│   └── styles.css                # (if applicable) Custom styles
│
├── routes/
│   └── uobRoutes.js              # Application routing configuration
│
├── services/
│   └── uobService.js             # Database queries and NLP processing
│
├── .env                          # Environment variables (not in repo)
├── .gitignore                    # Git ignore rules
├── check-models.js               # Model verification utility
├── final-test.js                 # Testing utilities
├── package.json                  # Node.js dependencies
├── package-lock.json             # Locked dependency versions
└── server.js                     # Application entry point
```

---

## 💬 How to Use the Chatbot

### For Students

1. **Access the Chatbot**: Navigate to `http://localhost:3000`
2. **Type Your Question**: Enter any question about UOB in natural language
3. **Get Instant Answers**: The chatbot will search its knowledge base and provide relevant responses

### Example Queries

**Academic Questions:**
- "Who teaches CSIS279 in SEG campus?"
- "What courses does Dr. Ferial Malaeb teach?"
- "When does the semester start?"

**Campus Information:**
- "What time does the university open?"
- "Is there a gym on campus?"
- "How do I access Moodle?"

**Administrative Queries:**
- "How do I pay tuition fees?"
- "What scholarships are available?"
- "How to get a transcript?"

**General Inquiries:**
- "What is UOB's mission?"
- "Who is the president of UOB?"
- "How can I contact UOB?"

---

## 🗄 Database Schema

### Table: `uob_faqs`

| Column | Type | Description |
|--------|------|-------------|
| `id` | INT (Primary Key, Auto Increment) | Unique identifier for each FAQ |
| `question` | VARCHAR(500) | The question text |
| `answer` | TEXT | The corresponding answer |

**Total Records**: 114 FAQs covering various university topics

**Categories Covered:**
- Course instructors (by campus: SEG and Koura)
- Campus facilities and services
- Academic procedures and policies
- Contact information
- Student life and resources
- Online systems (Moodle, SIS)
- Financial information
- General greetings and responses

---

## 🔧 Key Components

### 1. Server-Side Rendering (SSR)

The application uses **EJS templating** to render HTML on the server before sending it to the client. This provides:
- **Faster Initial Load**: Content is visible immediately without client-side JavaScript
- **Better SEO**: Search engines can easily crawl and index the content
- **Improved Performance**: Reduced client-side processing requirements

### 2. Natural Language Processing

The chatbot uses fuzzy string matching to:
- Handle typos and spelling variations
- Match similar questions with different wording
- Provide relevant answers even with imperfect queries

### 3. Database-Driven Responses

All FAQ data is stored in MariaDB, allowing:
- Easy content updates without code changes
- Scalable knowledge base expansion
- Fast query processing with indexed searches

---

## 🔐 Security Features

- **Environment Variables**: Sensitive data stored securely in `.env` file
- **SQL Injection Protection**: Parameterized queries prevent database attacks
- **Input Validation**: User queries are sanitized before processing
- **Error Handling**: Graceful error messages without exposing system details

---
## Screenshots
<img width="1917" height="962" alt="image" src="https://github.com/user-attachments/assets/34c4c6ae-8d9d-470b-8111-aeca08360ef6" />

<br /><br />

<img width="1918" height="975" alt="image" src="https://github.com/user-attachments/assets/b167075e-236d-4e1c-9451-e16be004eac1" />

<br /><br />

<img width="1918" height="963" alt="image" src="https://github.com/user-attachments/assets/fb550449-f00d-464d-9214-b487294b0dfc" />

<br /><br />

<img width="1917" height="971" alt="image" src="https://github.com/user-attachments/assets/bc9a0c40-f6e1-4c12-8134-eb1133e28314" />

