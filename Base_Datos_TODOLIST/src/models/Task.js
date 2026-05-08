import mongoose from "mongoose";

const taskSchema = new mongoose.Schema ({
    title: {
        type: String, 
        required: true, 
        trim: true,
    },
    description: {
        type: String, 
        required: true, 
        trim: true,
    },
    status: {
        type: String, 
        default: "pending", 
        enum: ['pending', 'in_progress', 'done'],
    },
    dueDate: {
        type: Date, 
    },
    owner: {
        type: mongoose.Schema.Types.ObjectId, 
        ref: "User", 
        required: true,
    },
    project: {
        type: String, 
        required: true,
        trim: true, 
    },
}, 
{timestamps: true }, 
); 

const Task = mongoose.model("Task", taskSchema); 

export default Task; 