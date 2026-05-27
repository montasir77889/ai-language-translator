#!/bin/bash

echo "🚀 Setting up AI Language Transition Tool..."

mkdir -p backend/routes frontend

npm init -y

npm install express cors dotenv axios
npm install --save-dev nodemon

# .gitignore
cat > .gitignore <<EOL
node_modules/
.env
EOL

# backend server
cat > backend/server.js <<EOL
const express = require("express");
const cors = require("cors");
require("dotenv").config();

const translateRoute = require("./routes/translate");

const app = express();

app.use(cors());
app.use(express.json());

app.use("/translate", translateRoute);

app.get("/", (req, res) => {
  res.send("AI Language Tool API Running");
});

const PORT = process.env.PORT || 5000;

app.listen(PORT, () => {
  console.log(\`Server running on port \${PORT}\`);
});
EOL

# translate route
cat > backend/routes/translate.js <<EOL
const express = require("express");
const router = express.Router();
const axios = require("axios");

router.post("/", async (req, res) => {
  try {
    const { text, source, target } = req.body;

    const response = await axios.post(
      "https://libretranslate.de/translate",
      {
        q: text,
        source,
        target,
        format: "text"
      }
    );

    res.json(response.data);

  } catch (err) {
    res.status(500).json({ error: "Translation failed" });
  }
});

module.exports = router;
EOL

# env file
cat > backend/.env <<EOL
PORT=5000
EOL

# frontend
cat > frontend/index.html <<EOL
<!DOCTYPE html>
<html>
<head>
  <title>AI Language Tool</title>
</head>
<body>
  <h1>AI Language Tool</h1>
</body>
</html>
EOL

# scripts
node -e "
const fs = require('fs');
const pkg = JSON.parse(fs.readFileSync('package.json'));

pkg.scripts = {
  start: 'node backend/server.js',
  dev: 'nodemon backend/server.js'
};

fs.writeFileSync('package.json', JSON.stringify(pkg, null, 2));
"

echo " Setup Complete!"
echo " Run: npm run dev"