import express from "express"; 
import authRoutes from "./authRoutes.js"; 
import taskRoutes from "./taskRoutes.js"; 
import userRoutes from "./userRoutes.js"; 


const router = express.Router(); 

router.use("/auth", authRoutes)
router.use(taskRoutes); 
router.use(userRoutes); 

export default router; 
