const express = require("express");
const router = express.Router();

const translate = require("google-translate-api-x");

router.post("/", async (req, res) => {
  try {
    const { text, target } = req.body;

    const result = await translate(text, {
      to: target
    });

    res.json({
      translatedText: result.text
    });

  } catch (error) {
    console.log(error);

    res.status(500).json({
      error: "Translation failed"
    });
  }
});

module.exports = router;