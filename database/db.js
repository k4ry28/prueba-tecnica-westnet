import { Sequelize } from "sequelize";

export const sequelize = new Sequelize(
  {
    dialect:"sqlite",
    host:"./database/db-test.sqlite",
  }
);


export const connectDB = async () => {
  try {
    await sequelize.authenticate();
    console.log('Connection to sqliteDB has been established successfully.');
    
    // Importar y sincronizar modelos
    const { syncDatabase } = await import('./sync.js');
    await syncDatabase();
    
  } catch (error) {
    console.error('Unable to connect to the database:', error);
  }
};
  
 