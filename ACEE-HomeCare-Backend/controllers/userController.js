import User from '../models/User.js';
import bcrypt from 'bcrypt';

// CREATE USER
export const createUser = async (req, res) => {
   
    try {
        const { full_name,email, mobile , password } = req.body;
            console.log(full_name ,  email, mobile , password );
             const hashedPassword = await bcrypt.hash(password, 10);
            
        const user = await User.create({
            full_name,
            email,
            last_login_at: Date.now(),
            mobile,
            email_verified_at: Date.now(),
            mobile_verified_at: Date.now(),
            password_hash: hashedPassword, // Set password_hash to the hashed password
            account_status: 'active'
        });
        res.status(201).json({
            message: 'User Created Successfully',
            data: user
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};

// GET ALL USERS
export const getUsers = async (req, res) => {
    try {
        const users = await User.findAll();

        res.status(200).json(users);

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};

// GET SINGLE USER
export const getUserById = async (req, res) => {
    try {
        const user = await User.findByPk(req.params.id);

        if (!user) {
            return res.status(404).json({
                message: 'User Not Found'
            });
        }

        res.status(200).json(user);

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};

// UPDATE USER
export const updateUser = async (req, res) => {
    try {
        const user = await User.findByPk(req.params.id);

        if (!user) {
            return res.status(404).json({
                message: 'User Not Found'
            });
        }

        await user.update(req.body);

        res.status(200).json({
            message: 'User Updated Successfully',
            data: user
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};

// DELETE USER
export const deleteUser = async (req, res) => {
    try {
        const user = await User.findByPk(req.params.id);

        if (!user) {
            return res.status(404).json({
                message: 'User Not Found'
            });
        }

        await user.destroy();

        res.status(200).json({
            message: 'User Deleted Successfully'
        });

    } catch (error) {
        res.status(500).json({
            message: error.message
        });
    }
};