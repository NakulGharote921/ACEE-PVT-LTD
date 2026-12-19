import express from 'express';

import {
    createUserRole,
    getUserRoles,
    getUserRoleById,
    updateUserRole,
    deleteUserRole
} from '../controllers/userRoleController.js';

const router = express.Router();

router.post('/POST', createUserRole);
router.get('/GET', getUserRoles);
router.get('/GET/:id', getUserRoleById);
router.put('/PUT/:id', updateUserRole);
router.delete('/DELETE/:id', deleteUserRole);

export default router;