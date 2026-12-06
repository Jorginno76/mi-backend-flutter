const express = require('express');
const cors = require('cors');
const mongoose = require('mongoose');

const app = express();
const port = process.env.PORT || 3000;

app.use(cors());
app.use(express.json());

// ⚠️ REVISA ESTA LÍNEA: Pon tu contraseña real de MongoDB Atlas
const uri = "mongodb+srv://jorginno76_db_user:Buj1S4suk3.JTR.*@micaja.wbdpwfd.mongodb.net/sample_mflix?retryWrites=true&w=majority";

// ---- DEFINIR EL MODELO ----
const Movie = mongoose.model('Movie', new mongoose.Schema({
  title: String,
  year: Number,
  plot: String
}), 'movies'); 

// ---- RUTA DE PRUEBA ----
app.get('/api/saludo', async (req, res) => {
  try {
    const movie = await Movie.findOne();
    
    if (!movie) {
      return res.json({ mensaje: 'No se encontraron películas en la BD.' });
    }
    
    res.json({ 
      mensaje: `Película encontrada: ${movie.title} (${movie.year})`,
      sinopsis: movie.plot,
      origen: 'MongoDB Atlas (sample_mflix)'
    });
  } catch (err) {
    res.status(500).json({ error: err.message });
  }
});

// ---- CONEXIÓN A LA BASE DE DATOS Y ARRANQUE DEL SERVIDOR ----
// Primero conectamos a MongoDB. Si funciona, arrancamos el servidor.
mongoose.connect(uri)
  .then(() => {
    console.log('✅ Conectado exitosamente a MongoDB Atlas');
    
    // El servidor solo se enciende si la base de datos responde
    app.listen(port, () => {
      console.log(`Servidor escuchando en el puerto ${port}`);
    });
  })
  .catch((error) => {
    console.error('❌ Error conectando a MongoDB:', error);
    console.log('El servidor no se iniciará porque no hay base de datos.');
  });