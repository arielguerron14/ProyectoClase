const express = require("express");
const app = express();

app.get("/", (req, res) => {
  res.send("Hola Mundo desde Docker y AWS EC2!");
});

const port = process.env.PORT || 3000;
app.listen(port, () => {
  console.log("Servidor corriendo en puerto " + port);
});
