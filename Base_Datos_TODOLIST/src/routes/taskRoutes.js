import express from "express"; 
import { body, param } from "express-validator";
import {getAllTasks, getTaskById, createTask, updateTask, deleteTask} from "../controllers/taskController.js";
import validate from "../middlewares/validation.js";
import isAdmin from "../middlewares/isAdminMiddleware.js";
import authMiddleware from "../middlewares/authMiddleware.js";

const router = express.Router(); 

const taskIdValidation = [
    param("id").isMongoId().withMessage("Task Id must be a valid MongoDB ObjectId")
]; 

const bodyTaskValidation = [
    body("name").notEmpty().withMessage("Name is required"), 
    body("description").notEmpty().withMessage("Description is required"),
    body("status").notEmpty().isIn(["pending", "in_progress", "done"]).withMessage("Status is required"), 
    body("dueDate").optional().isDate().withMessage("DueDate must be a valid date"), 
    body("owner").notEmpty().withMessage("Owner is required"), 
    body("project").notEmpty().withMessage("Project is required"), 
]; 

router.get("/tasks", authMiddleware, getAllTasks); 
router.get("/tasks/:id", authMiddleware, taskIdValidation, validate, getTaskById); 
router.post("/tasks", authMiddleware, bodyTaskValidation,  createTask); 
router.put("/tasks/:id", authMiddleware, taskIdValidation, bodyTaskValidation, validate, updateTask); 
router.delete("/tasks/:id", authMiddleware, taskIdValidation, validate, deleteTask); 

export default router; 
