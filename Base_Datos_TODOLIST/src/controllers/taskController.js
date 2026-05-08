import Task from "../models/Task.js";

const getAllTasks = async (req,res,next) => {
    try {
        const tasks = await Task.find({owner: req.user.id}); 
        res.json({results: tasks.length, data:{ tasks }}); 
    } catch (error) {
        next(error)
    }
}; 

const getTaskById = async (req,res,next) => {
    try {
        const task = await Task.findById(req.params.id).populate("owner", "name email",); 

        if (!task) {
            return res.status(404).json({ message: "Task not found"}); 
        }

        res.json({ data: {task}}); 
    } catch (error) {
        next(error)
    }
}; 

const createTask = async (req,res,next) => {
    try {
        const {title, description, status, dueDate, owner, project} = req.body; 
        const task = await Task.create({title, description, status, dueDate, owner, project}); 

        res.status(201).json(task); 
    } catch (error) {
        next(error)
    }
}; 

const updateTask = async (req,res,next) => {
    try {
        const {title, description, status, dueDate, owner, project} = req.body; 
        const taskId = req.params.id; 
        const updated = await Task.findByIdAndUpdate(taskId, {title, description, status, dueDate, owner, project}, {new: true, runValidators: true}); 

        if (!updated) {
            return res.status(404).json({ message: "Task not found"}); 
        }
        res.json({ data: {updated} }); 
    } catch (error) {
        next(error)
    }
}; 

const deleteTask = async (req,res,next) => {
    try {
        const task = await Task.findByIdAndDelete(req.params.id); 
        if (!task) {
            return res.status(404).json({ message: "Task not found"}); 
        }
        res.status(204).send(); 
    } catch (error) {
        next(error)
    }
}; 

export {getAllTasks, getTaskById, createTask, updateTask, deleteTask}; 