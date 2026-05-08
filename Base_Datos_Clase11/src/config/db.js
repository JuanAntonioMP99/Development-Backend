import { Sequelize } from "sequelize";

const sequelize = new Sequelize("biblioteca", "root", "ServidorChopper99", {
    host:"localhost",
    dialect:"mysql"
});

export default sequelize; 