import express from "express"; 

const app = express(); 
app.use(express.json()); //esta linea es para especificar que la informacion que vamos a estar trabajando es en formato JSON

app.listen(3000, ()=>{
    console.log('server runing http://localhost:3000'); 
})