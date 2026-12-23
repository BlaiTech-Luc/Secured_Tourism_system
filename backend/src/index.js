import dotenv from 'dotenv';
import connectDB from './config/database.js';
import app from './app.js';

dotenv.config({
    path: './.env'
});

const startServer = async () => {
    try {
        const app = (await import('./app.js')).default;
        const connectDB = (await import('./config/database.js')).default;
        await connectDB();

        app.on("error", (error) => {
            console.error("Error:", error);
            throw error;
            process.exit(1);
        });

        app.listen(process.env.PORT || 8000, () => {
            console.log(`Server is running on port ${process.env.PORT}`);
        });
    } catch (error) {
        console.error("Error starting the server:", error);
        /*process.exit(1);*/
    }
};

startServer();