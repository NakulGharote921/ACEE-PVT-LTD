import UserRole from '../models/userRole.js';

// 1. CREATE USER ROLE
export const createUserRole = async (req, res) => {
    try {

        const {
            user_id,
            role_id,
            assigned_by_user_id,
            valid_until
        } = req.body;
        console.log(user_id, role_id , assigned_by_user_id , valid_until);
        

        if (!user_id || !role_id) {
            return res.status(400).json({
                message: 'user_id and role_id are required'
            });
        }

        const userRole = await UserRole.create({
            user_id,
            role_id,
            assigned_by_user_id,
            assigned_at: new Date(),
            valid_until: valid_until || null
        });

        res.status(201).json({
            message: 'Role Assigned Successfully',
            data: userRole
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};


// 2. GET ALL USER ROLES
export const getUserRoles = async (req, res) => {
    try {

        const userRoles = await UserRole.findAll();

        res.status(200).json({
            message: 'User Roles Fetched Successfully',
            data: userRoles
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};


// 3. GET USER ROLE BY ID
export const getUserRoleById = async (req, res) => {
    try {

        const userRole = await UserRole.findByPk(
            req.params.id
        );

        if (!userRole) {
            return res.status(404).json({
                message: 'User Role Not Found'
            });
        }

        res.status(200).json({
            data: userRole
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};


// 4. UPDATE USER ROLE
export const updateUserRole = async (req, res) => {
    try {

        const userRole = await UserRole.findByPk(
            req.params.id
        );

        if (!userRole) {
            return res.status(404).json({
                message: 'User Role Not Found'
            });
        }

        const {
            role_id,
            assigned_by_user_id,
            valid_until
        } = req.body;

        await userRole.update({
            role_id,
            assigned_by_user_id,
            valid_until
        });

        res.status(200).json({
            message: 'User Role Updated Successfully',
            data: userRole
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};


// 5. DELETE USER ROLE
export const deleteUserRole = async (req, res) => {
    try {

        const userRole = await UserRole.findByPk(
            req.params.id
        );

        if (!userRole) {
            return res.status(404).json({
                message: 'User Role Not Found'
            });
        }

        await userRole.destroy();

        res.status(200).json({
            message: 'User Role Deleted Successfully'
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};