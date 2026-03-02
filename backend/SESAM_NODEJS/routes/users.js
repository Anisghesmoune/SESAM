// routes/users.js
const express = require('express');
const router = express.Router();
const sqlite3 = require('sqlite3').verbose();

// Connect to SQLite database
const db = new sqlite3.Database('./database.db');
function requireAdmin(req, res, next) {
    // Check if the user is authenticated and is an admin
    if (req.session && req.session.is_admin) {
        // If yes, proceed to the next middleware or route handler
        return next();
    } else {
        // If not, redirect to the login page or show an unauthorized message
        return res.status(403).send('Unauthorized');
    }
}
// User management route
router.get('/manage',requireAdmin, (req, res) => {
    // Query users from the database with status
    db.all('SELECT id, first_name, email, is_approuved, is_admin FROM users', (err, rows) => {
        if (err) {
            console.error('Error querying users:', err.message);
            return res.status(500).send('Internal Server Error');
        }
        // Render user management page with user data and status
        res.render('users', { users: rows ,username: req.session.username,isAdmin:req.session.is_admin} );
    });
});
router.post('/update',requireAdmin, (req, res) => {
    const updates = req.body; // Array of objects containing user updates
    updates.forEach(update => {
        const { id, isApproved, isAdmin } = update;
        db.run('UPDATE users SET is_approuved = ?, is_admin = ? WHERE id = ?', [isApproved, isAdmin, id], (err) => {
            if (err) {
                console.error('Error updating user:', err.message);
                return res.status(500).send('Internal Server Error');
            }
        });
    });
    res.redirect('/users/manage');
});


module.exports = router;
