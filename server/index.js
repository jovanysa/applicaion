//console.log('Hello World');
const express = require('express');
const PORT = 3000;
const app = express();

mongoose = require('mongoose');
DB_URI = 'mongodb+srv://jovanysameh991_db_user:GyJO16IVCdmx3Mym@cluster0.dqnwcgi.mongodb.net/';
const authRoutes = require('./routes/auth');
app.use(express.json());
app.use(authRoutes);
mongoose.connect(DB_URI).then(()=>{
    console.log('Connected to MongoDB');
}).catch((err)=>{
    console.log(err);
});
//app.get('/jovany',(req,res)=>{res.json({'message':'Hello World welcome to my server'});}),
app.listen(PORT,"0.0.0.0",function(){
    console.log(`Server is running on port ${PORT}`);
});
// const express = require('express');
// const mongoose = require('mongoose');

// const app = express();
// const PORT = 3000;

// const DB_URI = 'mongodb+srv://jovanysameh991_db_user:GyJO16IVCdmx3Mym@cluster0.dqnwcgi.mongodb.net/';

// const authRoutes = require('./routes/auth');

// app.use(express.json());
// app.use(authRoutes);

// mongoose
//   .connect(DB_URI)
//   .then(() => {
//     console.log('Connected to MongoDB');

//     app.listen(PORT, '0.0.0.0', () => {
//       console.log(`Server is running on port ${PORT}`);
//     });
//   })
//   .catch((err) => {
//     console.error('MongoDB Error:', err);
//   });