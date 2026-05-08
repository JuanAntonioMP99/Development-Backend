import Playlist from "../models/Playlist.js";
import Song from "../models/Song.js";

export const getPlaylists = async (req, res) => {
    try {
        const {name, user} = req.query; 
        const filters = {}; 
        if (name) filters.name = name; 
        if (user) filters.user = user; 

        const playlists = await Playlist.find(filters); 

        res.status(200).json(playlists)
    } catch (error) {
        console.log(error); 
        res.status(500).json({message: "internal server error"}); 
    }
}; 

export const addSongToPlaylist = async (req, res) => {
    try {
        const {playlistId} = req.params; 
        const {songId} = req.body;

        const playlist = await Playlist.findById(playlistId); 
        const song = await Song.findById(songId);

        if (!playlist) {
            return res.status(404).json({message: 'playlist not found '}); 
        }
        if (!song) {
            return res.status(404).json({message: 'song not found '}); 
        }

        if (playlist.songs.includes(songId)) {
            return res.status(409).json({message: 'This song is already in your playlist'}); 
        }

        playlist.songs.push(songId); 
        await playlist.save(); 
        res.status(200).json({message: `${song.name} added to ${playlist.name}`}); 

    } catch (error) {
        console.log(error); 
        res.status(500).json({message: "internal server error"}); 
    }
}; 

export const deleteSongOfPlaylist = async (req, res) => {
    try {
        const {playlistId} = req.params; 
        const {songId} = req.body;

        const playlist = await Playlist.findById(playlistId); 
        const song = await Song.findById(songId);

        if (!playlist) {
            return res.status(404).json({message: 'playlist not found '}); 
        }
        if (!song) {
            return res.status(404).json({message: 'song not found '}); 
        }
        if (!playlist.songs.includes(songId)) {
            return res.status(409).json({message: 'This song is not in your playlist'}); 
        }

        const updatedSongs = playlist.songs.filter(song => song.toString() !== songId); 
        playlist.songs = updatedSongs; 
        await playlist.save(); 
        res.status(200).json({message: `${song.name} deleted from ${playlist.name}`});

    } catch (error) {
        console.log(error); 
        res.status(500).json({message: "internal server error"}); 
    }
}; 