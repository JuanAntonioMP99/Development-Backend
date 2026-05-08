import mongoose from "mongoose";

const connectDB = async () => {
    try {
        const con = await mongoose.connect(process.env.MONGO_URI || "mongodb://localhost:27017/Base_Datos_TODOLIST"); 
        console.log(`MongoDB connected ${con.connection.host}`);
    } catch (error) {
        console.error("Error connecting MongoDB"); 
        process.exit(1); 
    }

}