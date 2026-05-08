import pool from "../conf/dbConfig.js";

export const getalMajors = async (req,res) => {
    try {
        const [result] = await pool.query('select * from major;');

        res.status(200).json(result);
    } catch (error) {
        console.log(error); 
        res.status(500).json('Error en el sistema');
    }
};

export const getMajorById = async (req,res) => {
    try {
        const id = req.params.id; 
        const [result] = await pool.query(`select * from major where majorId = ?`,[id]``);

        if (result.length === 0) {
            return res.status(404).json('Carrera no encontrada');
        }
        res.status(200).json(result[0]);

    } catch (error) {
        res.status(500);
    }
};

export const createMajor = async (req,res) => {
    try {
        const {} = req.body;
        const now = new Date(); 

        await pool.query('insert into major (name, createdAt, updatedAt) values (?,?,?)', [name, now, now]);
    } catch (error) {
        res.status(500);
    }
};

export const updateMajor = async (req,res) => {};

export const deleteMajor = async (req,res) => {};
