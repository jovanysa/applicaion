const express = require('express');
const User = require('../models/user');
const authRoutes = express.Router();
authRoutes.post("/api/signup",async (req,res)=>{
   try{
   const {name,email,password}= req.body;

   const existingUser =  await User.findOne({ email});



   if(existingUser){
res. status(400).json({message: 'User already exists'});
   }
let newUser = new User({
   name,
   email,
   password,
});
newUser =  newUser.save();
res.json(newUser);
}catch(e){
    res.status(500).json({error: e.message,});
}
});



module.exports = authRoutes;