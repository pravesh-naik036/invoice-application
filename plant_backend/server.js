const express = require('express');
const mongoose = require('mongoose');
const cors = require('cors');
const bodyParser = require('body-parser');
const authRoutes = require('./routes/auth');

const app = express();
app.use(cors());
app.use(bodyParser.json());

mongoose.connect('mongodb://localhost:27017/plantShopping',{
    // useNewUrlParser: true,
    // useUnifiedTopology: true
}).then(() => console.log('MongoDB Connected'))
  .catch(err => console.log(err));

app.use('/api/auth',authRoutes);

// server.js
app.get('/products', (req, res) => {
  console.log('Products api is getting called');
  const products = [
    { id: 1, name: "Aloe Vera", price: 150, image: "assets/images/Aloe_vera.jpeg" },
    { id: 2, name: "Snake Plant", price: 200, image: "assets/images/Snake_plant.jpeg" },
    { id: 3, name: "Money Plant", price: 120, image: "assets/images/Peace_lily.jpg" },
    { id: 4, name: "Peace Lily", price: 250, image: "assets/images/Spider_plant.jpg" },
    { id: 5, name: "Spider Plant", price: 180, image: "assets/images/cactus.jpg" },
    { id: 6, name: 'Jade Plant', price: 250.0, image: 'assets/images/jade_plant.jpg'},
    { id: 7, name: 'Swiss Cheese Plant', price: 400.0, image: 'assets/images/swiss_cheese_plant.jpg'},
    { id: 8, name: 'Orchids', price: 800.0, image: 'assets/images/orchids.jpg'},
    { id: 9, name: 'Jasmine', price: 450.0, image: 'assets/images/Jasmine.jpeg'},
    { id: 10, name: 'Tulip', price: 750.0, image: 'assets/images/Tulip.jpg'}
  ];
  res.json(products);
});


const PORT = 5000;
// app.listen(PORT, () => console.log(`Server running on port ${PORT}`));
app.listen(5000, "0.0.0.0", () => {
  console.log("Server running on http://0.0.0.0:5000");
});

