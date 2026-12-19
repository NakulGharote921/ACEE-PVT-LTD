import { DataTypes } from 'sequelize';
import sequelize from '../config/database.js';

const UserRole = sequelize.define('UserRole', {

    user_role_id: {
        type: DataTypes.UUID,
        primaryKey: true,
        defaultValue: DataTypes.UUIDV4
    },

    user_id: {
        type: DataTypes.UUID,
        allowNull: false
    },

    role_id: {
        type: DataTypes.UUID,
        allowNull: false
    },

    assigned_by_user_id: {
        type: DataTypes.UUID,
        allowNull: true
    },

    assigned_at: {
        type: DataTypes.DATE,
        allowNull: false,
        defaultValue: DataTypes.NOW
    },

    valid_until: {
        type: DataTypes.DATE,
        allowNull: true
    }

}, {
    tableName: 'user_roles',
    timestamps: false
});

export default UserRole;