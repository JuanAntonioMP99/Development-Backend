import { Router } from "express";
import { getBooks, getBookById, insertBook, updateBook, deleteBook } from "../controllers/bookControllers.js";

const router = Router();

router.get("/", getBooks);

router.get("/:id", getBookById); 

router.post("/", insertBook); 

router.put("/", updateBook); 

router.delete("/", deleteBook); 

export default router; 