const express = require('express');
const router = express.Router();
const axios = require('axios');
const http = require('http');
const sqlite3 = require('sqlite3').verbose();

// Connect to SQLite database
const db = new sqlite3.Database('./database.db', (err) => {
  if (err) {
    console.error('Error connecting to database:', err.message);
  } else {
    console.log('Connected to the database');
  }
});
// Main route
router.get('/', async (req, res) => {
  try {
    const isAdmin = req.session.is_admin || true;
    const rows = await getAllNodes();
    res.render('garage', { nodes: rows, username: req.session.username, isAdmin });
  } catch (error) {
    console.error('Error querying nodes:', error.message);
    res.status(500).send('Internal Server Error');
  }
});

// Function to retrieve all nodes
function getAllNodes() {
  return new Promise((resolve, reject) => {
    db.all('SELECT id, name, address, port FROM nodes', (err, rows) => {
      if (err) {
        reject(err);
      } else {
        resolve(rows);
      }
    });
  });
}

/* Middleware to check authentication
//router.use((req, res, next) => {
  if (!req.session.userId) {
    return res.redirect('/auth/login'); // Redirect to login page if not authenticated
  }
  next();
});*/

// Control endpoint
router.post('/control', async (req, res) => {
  try {
    const inputState = req.body.inputState;
    const user = req.session.username;
    const url = `http://${inputState}`;

    const response = await axios.get(url);
    const data = response.data;

    const parts = inputState.split(':');
    const Address_node = parts[0];
    const partis=inputState.split('=');
    const acti =partis[1];
    const row = await getNodeByAddress(Address_node);
    const node_name = row.name;
    await insertHistory(node_name + '_' + acti, user);

    res.redirect('/garage');
  } catch (error) {
    console.error('Error during control:', error.message);
    res.status(500).json({ error: 'An error occurred while processing the request' });
  }
});

// Function to retrieve node details by address
function getNodeByAddress(address) {
  return new Promise((resolve, reject) => {
    db.get('SELECT * FROM nodes WHERE address = ?', [address], (err, row) => {
      if (err) {
        reject(err);
      } else {
        resolve(row);
      }
    });
  });
}

// Function to insert history record
function insertHistory(event, user) {
  return new Promise((resolve, reject) => {
    db.run('INSERT INTO history (event, user) VALUES (?, ?)', [event, user], (err) => {
      if (err) {
        reject(err);
      } else {
        console.log('History saved successfully');
        resolve();
      }
    });
  });
}

// History endpoint
router.get('/history', async (req, res) => {
  try {
    const rows = await getAllHistory();
    res.render('history', { history: rows, username: req.session.username });
  } catch (error) {
    console.error('Error retrieving history:', error.message);
    res.status(500).send('Internal Server Error');
  }
});

// Function to retrieve all history records
function getAllHistory() {
  return new Promise((resolve, reject) => {
    db.all('SELECT * FROM history ORDER BY timestamp DESC', (err, rows) => {
      if (err) {
        reject(err);
      } else {
        resolve(rows);
      }
    });
  });
}
router.get('/android/history', async (req, res) => {
  console.log('rows');
  try {
    const rows = await getAllHistory();
    res.status(200).json({ history: rows, username: req.session.username });
    console.log(rows);
  } catch (error) {
    console.error('Error retrieving history:', error.message);
    res.status(500).json({ error: 'Internal Server Error' });
  }
});
router.post('/android/control', async (req, res) => {
  try {
    const inputState = req.body.inputState;
    const user = req.session.username;
    const url = `http://${inputState}`;

    const response = await axios.get(url);
    const data = response.data;

    const parts = inputState.split(':');
    const Address_node = parts[0];
    const partis=inputState.split('=');
    const acti =partis[1];
    const row = await getNodeByAddress(Address_node);
    const node_name = row.name;
    await insertHistory(node_name + '_' + acti, user);

    res.redirect('/garage');
  } catch (error) {
    console.error('Error during control:', error.message);
    res.status(500).json({ error: 'An error occurred while processing the request' });
  }
});

module.exports = router;
