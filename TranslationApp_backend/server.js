require('dotenv').config();
const express = require('express');
const cors = require('cors');

const app = express();
const PORT = process.env.PORT || 3000; // Changed to 3000 to match frontend

// CORS configuration - simplified
app.use(cors({
  origin: '*', // For development only - restrict in production
  methods: ['GET', 'POST', 'OPTIONS'],
  allowedHeaders: ['Content-Type']
}));

app.use(express.json());

// Routes
app.use('/api', require('./translationRoutes'));

// Health check endpoint
app.get('/', (req, res) => {
  res.send('Translation backend is running!');
});

// Add a specific test endpoint
app.get('/test', (req, res) => {
  res.json({ message: 'Backend connection test successful!' });
});

app.listen(PORT, () => {
  console.log(`Server running on port ${PORT}`);
});