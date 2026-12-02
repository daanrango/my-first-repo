const express = require("express");

const app = express();
const PORT = 3000;

app.get("/", (req, res) => {
  res.send("Hola mundo desde Node.js");
});

app.listen(PORT, "0.0.0.0", () => {
  console.log(`Run services on ${PORT}`);
});
