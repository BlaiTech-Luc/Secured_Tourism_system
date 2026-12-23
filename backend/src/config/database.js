import psql from "pg";

const connectDB = async () => {
  try {
    const client = new psql.Client({
      user: process.env.DB_USER,
        host: process.env.DB_HOST,
        database: process.env.DB_NAME,
        password: process.env.DB_PASSWORD,
        port: process.env.DB_PORT,
    });
    await client.connect();//awaits to execute the async function to connect to the database
    console.log("Connected to the database"); 
  } catch (error) {
    console.error("Error connecting to the database:", error);
    process.exit(1); // Exit the process with an error code
  } 
};

export default connectDB;