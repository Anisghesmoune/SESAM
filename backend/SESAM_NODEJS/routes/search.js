// routes/search.js
const express = require('express');
const router = express.Router();
const sqlite3 = require('sqlite3').verbose();
const dgram = require('dgram');

// Connect to SQLite database
const db = new sqlite3.Database('./database.db', (err) => {
  if (err) {
    console.error('Error connecting to database:', err.message);
  } else {
    console.log('Connected to the database');
  }
});

let nodes = [];
const udpPort = 12345;
const server = dgram.createSocket('udp4');

server.on('message', (msg, rinfo) => {
  //console.log(`Received message from ${rinfo.address}:${rinfo.port}: ${msg}`);
  // Parse the message, assuming it's in a specific format
  const data = msg.toString();
  const parts = data.split(' __');
  const name = parts[0];
  const address = rinfo.address;
  const port0 =parts[1].split(':');
  const port=port0[1];
  
  // Add the node to the list if it's not already present
  if (!nodes.some(node => node.name === name)) {
    nodes.push({ name, address, port });
    console.log(`Added new node: ${name} (${address}:${port})`);
  }
});
server.on('listening', () => {
  const address = server.address();
  console.log(`UDP server listening on ${address.address}:${address.port}`);
});

server.bind(udpPort);


// Route for searching nodes and saving to the database
router.get('/', (req, res) => {
  if (!req.session.userId) {
    return res.redirect('/auth/login'); // Redirect to login page if not authenticated
}
  res.render('search', { nodes: nodes });
});

router.post('/saveNode', (req, res) => {
  const { name, address, port } = req.body;
  // Check if the node with the same name exists in the database
  db.get('SELECT * FROM nodes WHERE name = ?', [name], (err, row) => {
    if (err) {
      console.error('Error checking database for existing node:', err.message);
      res.status(500).send('Error saving node to database');
    } else {
      if (row) {
        // Update existing node
        db.run('UPDATE nodes SET address = ?, port = ? WHERE name = ?', [address, port, name], err => {
          if (err) {
            console.error('Error updating node in database:', err.message);
            res.status(500).send('Error saving node to database');
          } else {
            res.redirect("/search");
          }
        });
      } else {
        // Insert new node
        db.run('INSERT INTO nodes (name, address, port) VALUES (?, ?, ?)', [name, address, port], err => {
          if (err) {
            console.error('Error inserting node into database:', err.message);
            res.status(500).send('Error saving node to database');
          } else {
            res.redirect("/dashboard");
          }
        });
      }
    }
  });
});

// Route to check if a node exists in the database
router.get('/checkNodeExists', (req, res) => {
  const name = req.query.name;
  db.get('SELECT * FROM nodes WHERE name = ?', [name], (err, row) => {
    if (err) {
      console.error('Error checking database for existing node:', err.message);
      res.status(500).json({ exists: false, error: err.message });
    } else {
      res.status(200).json({ exists: !!row });
    }
  });
});

module.exports = router;
