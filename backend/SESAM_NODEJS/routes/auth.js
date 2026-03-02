// routes/auth.js
const express = require('express');
const router = express.Router();
const sqlite3 = require('sqlite3').verbose();
// Connect to SQLite database
const db = new sqlite3.Database('./database.db');

// Login route
router.get('/login', (req, res) => {
  if (req.session.userId) {
      res.redirect('/dashboard');
  } else {
      const error = req.query.error ? req.query.error : null;
      res.render('login', { error });
  }
});

router.post('/login', (req, res) => {
    console.log(req.body);
  const { email, password } = req.body;
  // Check if user exists in the database
  db.get('SELECT id ,is_admin FROM users WHERE email = ? AND password = ?', [email, password], (err, row) => {
    if (err) {
      console.error(err);
      res.status(500).send('Internal Server Error');
      return;
    }
    if (!row) {
        res.redirect('/auth/login?error=Invalid%20email%20or%20password');
      return;
    }
    // Register session with user ID
    req.session.userId = row.id;
    if (row.is_admin) {
      req.session.is_admin = true;
  }
    const userId = row.id;
    //const isAdmin = req.session.is_admin;
    db.get('SELECT first_name FROM users WHERE id = ?', [userId], (err, row) => {
        if (err) {
            console.error('Error fetching username:', err.message);
            return;
        }
        if (!row) {
            console.error('User not found');
            return;
        }
        req.session.username = row.first_name;
    res.redirect('/dashboard'); // Redirect to dashboard or another page
  });
});
});
////////////logout///////////////////////////////////////////////////////////////////
router.get('/logout', (req, res) => {
    // Destroy session and redirect to login page
    req.session.destroy((err) => {
      if (err) {
        console.error(err);
      }
      res.redirect('/auth/login');
    });
  });
  //////////////////////register///////////////////////////////////////////////////////
  router.get('/register', (req, res) => {
    // Get the error message from the query string, if it exists
    const error = req.query.error ? req.query.error : null;
    // Render the register form with an optional error message
    res.render('register', { error });
  });
 
router.post('/register', (req, res) => {
    const { first_name,last_name, email, password, confirmPassword } = req.body;

    // Check if passwords match
    if (password !== confirmPassword) {
        // Redirect with error message if passwords don't match
        res.redirect('/auth/register?error=Passwords%20do%20not%20match');
        return;
    }

    // Check if the email already exists in the database
    db.get('SELECT id FROM users WHERE email = ?', [email], (err, row) => {
        if (err) {
            console.error('Error checking if email exists:', err.message);
            // Render the register page with an error message in red
            res.render('register', { error: 'Internal Server Error', isError: true });
            return;
        }

        if (row) {
            // If the email already exists, render the register page with an error message in red
            res.render('register', { error: 'Email already exists', isError: true });
            return;
        }

        // Insert the new user into the database
        db.run('INSERT INTO users (first_name,last_name, email, password) VALUES (?, ?, ?,?)', [first_name,last_name, email, password], (err) => {
            if (err) {
                console.error('Error registering user:', err.message);
                // Render the register page with an error message in red
                res.render('register', { error: 'Error registering user', isError: true });
                return;
            }

            // Redirect to the login page upon successful registration
            res.redirect('/auth/login');
        });
    });
});
router.post('/android/login', (req, res) => {
  const { email, password } = req.body;

  db.get('SELECT id, is_admin FROM users WHERE email = ? AND password = ?', [email, password], (err, row) => {
      if (err) {
          console.error(err);
          res.status(500).send('Internal Server Error');
          return;
      }

      if (!row) {
          res.status(401).send('Invalid email or password');
          return;
      }

      const isAdmin = row.is_admin !== null && row.is_admin === true;
      req.session.userId = row.id;
      req.session.is_admin = isAdmin;
      console.log(req.session.userId);
      const userId = row.id;
      db.get('SELECT first_name FROM users WHERE id = ?', [userId], (err, row) => {
          if (err) {
              console.error('Error fetching username:', err.message);
              res.status(500).send('Internal Server Error');
              return;
          }

          if (!row) {
              console.error('User not found');
              res.status(500).send('Internal Server Error');
              return;
          }

          req.session.username = row.first_name;

          res.status(200).send({ message: 'Login successful', userId: req.session.userId, username: req.session.username });
      });
  });
});
///////////////////////////////////////////////////////android register//////////////////
router.post('/android/register', (req, res) => {
  const { first_name, last_name, email, password, confirmPassword } = req.body;
  console.log(email);

  // Check if passwords match
  if (password !== confirmPassword) {
      // Send response with error message if passwords don't match
      res.status(400).json({ error: "Passwords do not match" });
      return;
  }

  // Check if the email already exists in the database
  db.get('SELECT id FROM users WHERE email = ?', [email], (err, row) => {
      if (err) {
          console.error('Error checking if email exists:', err.message);
          // Send response with error message
          res.status(500).send({ error: "Internal Server Error" });
          return;
      }

      if (row) {
          // If the email already exists, send response with error message
          res.status(409).send({ error: "Email already exists" });
          console.log("Email already exists");
          return;
      }

      // Insert the new user into the database
      db.run('INSERT INTO users (first_name, last_name, email, password) VALUES (?, ?, ?, ?)', [first_name, last_name, email, password], (err) => {
          if (err) {
              console.error('Error registering user:', err.message);
              // Send response with error message
              res.status(500).json({ error: "Error registering user" });
              return;
          }

          // Send response indicating successful registration
          res.status(200).json({ message: "Registration successful" });
          console.log("Registration successful");
      });
  });
});
router.post('/android/updatepassword', async (req, res, next) => {
    try {
        const { password, newPassword, confirmPassword } = req.body;
        const id = req.session.userId;
        console.log(id);

        // Fetch user from the database
        const row = await new Promise((resolve, reject) => {
            const sql = 'SELECT * FROM users WHERE id = ?';
            db.get(sql, [id], (err, row) => {
                if (err) {
                    reject(err);
                } else {
                    resolve(row);
                }
            });
        });

        // Check if the user exists
        if (!row) {
            throw new Error('User does not exist');
        }

        // Check if the provided password matches the user's password
        if (password !== row.password) {
            throw new Error('Invalid password');
        }

        // Check if the new password matches the confirmation
        if (newPassword !== confirmPassword) {
            throw new Error('Passwords do not match');
        }

        // Update the user's password in the database
        await new Promise((resolve, reject) => {
            const sql = 'UPDATE users SET password = ? WHERE id = ?';
            db.run(sql, [newPassword, id], (err) => {
                if (err) {
                    reject(err);
                } else {
                    resolve();
                }
            });
        });

        // Send success response
        res.status(200).json({ status: true });

    } catch (error) {
        // Pass the error to the error handling middleware
        next(error);
    }
});
router.post('/android/updatefirstname', async (req, res, next) => {
    try {
        const { fistname } = req.body;
        const id = req.session.userId;
        console.log(id);

        // Fetch user from the database
        const row = await new Promise((resolve, reject) => {
            const sql = 'SELECT * FROM users WHERE id = ?';
            db.get(sql, [id], (err, row) => {
                if (err) {
                    reject(err);
                } else {
                    resolve(row);
                }
            });
        });

        // Check if the user exists
        if (!row) {
            throw new Error('User does not exist');
        }

        // Update the user's password in the database
        await new Promise((resolve, reject) => {
            const sql = 'UPDATE users SET first_name = ? WHERE id = ?';
            db.run(sql, [fistname, id], (err) => {
                if (err) {
                    reject(err);
                } else {
                    resolve();
                }
            });
        });

        // Send success response
        res.status(200).json({ status: true });

    } catch (error) {
        // Pass the error to the error handling middleware
        next(error);
    }
});
router.get('/android/getData', async (req, res) => {
    try {
        const id = req.session.userId;
        // Fetch user from the database
        const row = await new Promise((resolve, reject) => {
            const sql = 'SELECT * FROM users WHERE id = ?';
            db.get(sql, [id], (err, row) => {
                if (err) {
                    reject(err);
                } else {
                    resolve(row);
                }
            });
        });
        console.log(row.email);
        if (row) {
            const info = row.email + ';' + row.last_name + ';' + row.first_name;
            // If user exists, return the relevant data as JSON response
            return res.status(200).json(  info);
        } else {
            // If user doesn't exist, return a 404 status code
            return res.status(404).json({ error: "User not found" });
        }
    } catch (error) {
        return res.status(500).json({ error: "Internal Server Error" });
    }
});

router.get('/android/logout', (req, res) => {
    // Destroy session
    req.session.destroy((err) => {
        if (err) {
            console.error(err);
            // If there's an error, send a server error response
            return res.status(500).send('Internal Server Error');
        }
        // Send a success response with status code 200
        return res.status(200).send('Logout successful');
    });
});


router.get('/android/logout', (req, res) => {
    // Destroy session
    req.session.destroy((err) => {
        if (err) {
            console.error(err);
            // If there's an error, send a server error response
            return res.status(500).send('Internal Server Error');
        }
        // Send a success response with status code 200
        return res.status(200).send('Logout successful');
    });
});


module.exports = router;
