import mongoose from "mongoose";

const PlaylistSchema = new mongoose.Schema({
    name: {type: String, required: true},
    user: {
        type: mongoose.Types.ObjectId, 
        ref: 'user', 
        required: true,
    },
    songs: [
        {
            type: mongoose.Types.ObjectId, 
            ref: "song", 
        }
    ]
}, {timestamps: true}); 

const Playlist = mongoose.Model('playlist', PlaylistSchema); 

export default Playlist; 