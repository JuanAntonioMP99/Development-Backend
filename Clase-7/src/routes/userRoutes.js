import express from "express"; 
import { createUser, deleteUser, getUserBYId, getUsers, updateUser } from "../controllers/userController.js";

const router = express.Router();

router.get("/users", getUsers);
router.get("/users/:id", getUserBYId);
router.post("/users", createUser);
router.put("/users/:id", updateUser);
router.delete("/users/:id", deleteUser);

export default router; 