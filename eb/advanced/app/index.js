// server.js

const express = require('express');
const path = require('path');
const app = express();

// // Serve static files from the current directory
// app.use(express.static(__dirname));

// Serve static files from the 'public' directory
app.use(express.static(path.join(__dirname, 'public')));

// Serve the index.html on the root path
app.get('/home', (req, res) => {
    res.sendFile(path.join(__dirname, 'index.html'));
});


// // Serve base.html (or index.html) on every path to allow Mithril.js to handle routing
// app.get('*', (req, res) => {
//     res.sendFile(path.join(__dirname, 'base.html'));
// });

// Start the server on port 3000
app.listen(3000, () => {
    console.log('Server running on http://localhost:3000');
});
