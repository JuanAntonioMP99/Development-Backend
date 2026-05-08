import express from "express"; 
import router from "./src/routes/bookRoutes.js";

const app = express();

app.use(express.json());

app.use("/api/books", router);

app.listen (3000, () => {
    console.log ('Servidor corriendo en hhtp://localhost:3000');
});