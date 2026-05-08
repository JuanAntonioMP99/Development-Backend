import mysql from "mysql2/promise.js"; 

const dbConfig = {
    host: "localhost",
    user: "root",
    password: "ServidorChopper99",
    database: "biblioteca"
}


const pool = mysql.createConnection(dbConfig);



export default pool; 
