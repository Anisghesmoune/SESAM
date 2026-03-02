// server.js
const express = require('express');
const session = require('express-session');
const authRoutes = require('./routes/auth');
const dashboardRoutes = require('./routes/dashboard');
const usersRoutes = require('./routes/users');
const sqlite3 = require('sqlite3').verbose();
const bodyParser = require('body-parser');
const app = express();
const searchRoutes = require('./routes/search');
const garageRoute = require('./routes/garage');


function requestLogger(req, res, next) {
  console.log(`${new Date().toISOString()} - ${req.method} ${req.url}`);
  next();
}
 //////////////////////////////////
app.use(bodyParser.urlencoded({ extended: true }));
app.use(bodyParser.json());
// Connect to SQLite database
const db = new sqlite3.Database('./database.db', (err) => {
    if (err) {
      console.error('Error connecting to database:', err.message);
    } else {
      console.log('Connected to the database');
    }
  });

// Set up session middleware
app.use(session({
  secret: 'your_secret_key',
  resave: false,
  saveUninitialized: true
}));

// Set EJS as the view engine
app.set('view engine', 'ejs');

app.use(requestLogger);
app.use('/auth', authRoutes);
app.use('/dashboard', dashboardRoutes);
app.use('/', dashboardRoutes);
app.use('/users', usersRoutes);
app.use('/search', searchRoutes);
app.use('/garage', garageRoute);
// Serve static assets
app.use(express.static('public'));

// Start the server
const PORT = process.env.PORT || 3000;
app.listen(PORT,'0.0.0.0', () => console.log(`Server is running on port ${PORT}`));
