const express = require('express');
const router = express.Router();

// Admin dashboard route
router.get('/admin', isAdmin, (req, res) => {
    res.render('adminDashboard', { isAdmin: true });
});

// Middleware to check if user is admin
function isAdmin(req, res, next) {
    // Check if user is logged in and is an admin
    if (req.session && req.session.isAdmin) {
        return next();
    }
    res.redirect('/login'); // Redirect to login page if not admin
}

module.exports = router;