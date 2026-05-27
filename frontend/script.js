async function translateText() {

  const text = document.getElementById("inputText").value;

  const source =
    document.getElementById("sourceLang").value;

  const target =
    document.getElementById("targetLang").value;

  const output =
    document.getElementById("outputText");

  if (!text.trim()) {
    output.innerText = "Please enter text.";
    return;
  }

  output.innerText = "Translating... ⏳";

  try {

    const res = await fetch(
      "http://localhost:5000/translate",
      {
        method: "POST",

        headers: {
          "Content-Type": "application/json"
        },

        body: JSON.stringify({
          text,
          source,
          target
        })
      }
    );

    const data = await res.json();

    output.innerText =
      data.translatedText || "Translation failed.";

  } catch (error) {

    console.log(error);

    output.innerText =
      "Server connection failed.";

  }
}