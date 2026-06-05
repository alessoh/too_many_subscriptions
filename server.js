const express = require('express');
const path = require('path');

const app = express();
// Cloud Run sets the PORT environment variable, defaults to 8080
const port = process.env.PORT || 8080;

// Serve static files from the current directory
app.use(express.static(__dirname));

// Send the main HTML file for all other requests
app.get('*', (req, res) => {
  res.sendFile(path.join(__dirname, 'tally.html'));
});

app.listen(port, () => {
  console.log(`Server is running on port ${port}`);
});
