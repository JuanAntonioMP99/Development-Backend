import mongoose from "mongoose";

const SongSchema = new mongoose.Schema({
    name: {type: String, required: true},
    email: {type: String, unique: true, required: true},
    password: {type: String} 
}, {timestamps: true}); 

const Song = mongoose.Model('song', SongSchema); 

export default Song; 