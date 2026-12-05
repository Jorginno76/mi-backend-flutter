const express = require("express");
const cors = require("cors");
const app = express();
const port = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

app.get("/api/saludo", (req, res) => {
  res.json({ mensaje: "¡Hola desde el backend en Render!", fecha: new Date() });
});

app.listen(port, () => {
  console.log("Servidor escuchando en el puerto " + port);
}); 