require('dotenv').config();
const express = require('express');
const cors = require('cors');
const path = require('path'); // Import path module
const uobRoutes = require('./routes/uobRoutes');

const app = express();

// Middleware
app.use(express.static('public')); // Serves images like BalamandLogo.png
app.use(cors());
app.use(express.urlencoded({ extended: true }));
app.use(express.json());

// View Engine Setup
// This tells Express to look for .ejs files inside the 'ejs' folder
app.set('view engine', 'ejs');
app.set('views', path.join(__dirname, 'ejs'));

// API Routes
app.use('/api/uob', uobRoutes);

// Frontend Route: Renders the Chatbot Page
app.get('/chatbot', (req, res) => {
    res.render('chatbot'); 
});


app.all("/*all", (req, res) => {
    res.render('notfound')
});

// Default port
const PORT = process.env.PORT || 3003;
app.listen(PORT, () => {
    console.log('Server is running on port ' + PORT);
    console.log('Chatbot available at http://localhost:' + PORT);
});