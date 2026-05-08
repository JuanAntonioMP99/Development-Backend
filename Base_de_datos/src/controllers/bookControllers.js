import pool from "../config/db.js";

const getBooks = async (req, res) => {
    const getQuery = "SELECT libroId.nombreautorId FROM libro;";
    try {
        const [rows] = await pool.query(getQuery);
        res.json(rows);
    } catch (error) {
        console.log(error); 
        res.status(500).json({ error: "Error consultando libros" });
    }
};

const getBookById = async (req,res) => {
    const { id } = req.params; 
    const getBookByIdQuery = "select * from libro where libroId=?";
    try {
        const [rows] = await pool.query(getBookByIdQuery); 
        res.json(rows);
    } catch (error) {
        console.log(error); 
        res.status(500).json({ error: "Libro no encontrado" });
    }
};

const insertBook = async (req,res) => {
    const { nombre, autorId } = req.body; 
    const insertBookQuery = "insert into libro (nombre, autorId) values (?, ?)";
    try {
        const [result] = await pool.query(insertBookQuery, [nombre, autorId]); 
        
        res.status(201).json({message: "Libro añadido", book: {libroId: result.insertId, nombre, autorId}});
    } catch (error) {
        console.log(error); 
        res.status(500).json({ error: "Error al añadir el libro" });
    }
};

const updateBook = async (req,res) => {
    const { id } = req.params; 
    const { nombre, autorId } = req.body; 
    const updateBookQuery = "update libro set nombre=?, autorId=? where libroId=?";
    try {
        const [result] = await pool.query(updateBookQuery, [nombre, autorId, id]); 

        if (result.affectedRows === 0){
            return res.status(404).json({ error: "libro no encontrado"}); 
        }
        res.json({message: "Libro actualizado"});
    } catch (error) {
        console.log(error); 
        res.status(500).json({ error: "Error consoulting books" });
    }
};

const deleteBook = async (req,res) => {
    const { id } = req.params; 
    const deleteBookQuery = "delete libro where libroId=?";
    try {
        const [result] = await pool.query(deleteBookQuery, [id]); 

        if (result.affectedRows === 0){
            return res.status(404).json({ error: "libro no encontrado"}); 
        }
        res.status(204).json({message: "Libro eliminado"});
    } catch (error) {
        console.log(error); 
        res.status(500).json({ error: "Error consoulting books" });
    }
};

export { getBooks, getBookById, insertBook, updateBook, deleteBook };