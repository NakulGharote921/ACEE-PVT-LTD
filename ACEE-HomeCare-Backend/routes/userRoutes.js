import express from 'express';

import {
    createUser,
    getUsers,
    getUserById,
    updateUser,
    deleteUser
} from '../controllers/userController.js';

const router = express.Router();

router.post('/POST', createUser);
router.get('/GET', getUsers);
router.get('/GET/:id', getUserById);
router.put('/PUT/:id', updateUser);
router.delete('/DELETE/:id', deleteUser);

export default router;