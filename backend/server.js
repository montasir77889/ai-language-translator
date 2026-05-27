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
  console.log(`Server running on port ${PORT}`);
});
