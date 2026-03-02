// routes/dashboard.js
const express = require('express');
const router = express.Router();
const os = require('os');
const sqlite3 = require('sqlite3').verbose();

const db = new sqlite3.Database('./database.db', (err) => {
    if (err) {
      console.error('Error connecting to database:', err.message);
    } else {
      console.log('Connected to the database');
    }
  });



router.use((req, res, next) => {
  // Get network interfaces information
  const networkInterfaces = os.networkInterfaces();

  // Find the WiFi interface
  const wifiInterface = Object.values(networkInterfaces).find(iface => {
      return iface.some(addr => addr.family === 'IPv4' && addr.internal === false);
  });

  // Extract SSID from the WiFi interface
  const ssid = wifiInterface ? wifiInterface[0].address : 'Unknown';
  // Set up dummy netmask and gateway for demonstration purposes
  const netmask = wifiInterface ? wifiInterface[0].netmask :'Unknown';
  const gateway = wifiInterface ? wifiInterface[0].cidr :'Unknown';;

  // Create a dummy network object with SSID, netmask, and gateway
  const network = {
      ssid,
      netmask,
      gateway
  };

  // Set WiFi information in locals to pass it to the template
  res.locals.networks = [network];
  next();
});
// Dashboard route
router.get('/', (req, res) => {
  // Check if user is authenticated (user ID is stored in session)
  db.all('SELECT id, name, address, port FROM nodes', (err, rows) => {
    if (err) {
        console.error('Error querying nodes:', err.message);
        return res.status(500).send('Internal Server Error');
    }

  if (!req.session.userId) {
      return res.redirect('/auth/login'); // Redirect to login page if not authenticated
  }
  // Check if the user is an admin
  const isAdmin = req.session.is_admin || false; // Default to false if isAdmin is not set
  // Render the dashboard page with username and isAdmin passed as variables
  res.render('dashboard', { 
      username: req.session.username,isAdmin,nodes:rows});
});
});
module.exports = router;
