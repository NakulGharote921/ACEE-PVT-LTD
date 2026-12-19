import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';
import userRoleRoutes from './routes/userRoleRoutes.js';
import sequelize from './config/database.js';
import userRoutes from './routes/userRoutes.js';

const app = express();
app.use("/api/userRoles", userRoleRoutes);
app.use(cors());
app.use(express.json());

// Routes
app.use('/api/users', userRoutes);

// Server + Database
const PORT = process.env.PORT || 5000;

const startServer = async () => {
    try {
        await sequelize.authenticate();

        console.log('PostgreSQL Connected Successfully');

        app.listen(PORT, () => {
            console.log(`Server running on port localhost:http://${PORT}`);
        });

    } catch (error) {
        console.error('Database Connection Error:', error.message);
    }
};

startServer();