import { DataTypes } from 'sequelize';
import sequelize from '../config/database.js';

const User = sequelize.define('User', {

    user_id: {
        type: DataTypes.UUID,
        primaryKey: true,
        defaultValue: DataTypes.UUIDV4
    },
    full_name: {
        type: DataTypes.STRING(100),
        allowNull: false
    },

    email: {
        type: DataTypes.STRING(255),
        unique: true
    },
    last_login_at: {
        type: DataTypes.DATE,
        allowNull: true
    },
    mobile_verified_at: {
        type: DataTypes.DATE,
        allowNull: false
    },

    mobile: {
        type: DataTypes.STRING(20),
        unique: true,
        allowNull: false
    },
    password_hash: {
        type: DataTypes.STRING(255),
        allowNull: false
    },
    email_verified_at: {
        type: DataTypes.DATE,
        allowNull: false
    },
    account_status: {
    type: DataTypes.STRING(30),
    allowNull: false,
    defaultValue: 'active'
}
}, {
    tableName: 'users',
    timestamps: true,
    createdAt: 'created_at',
    updatedAt: 'updated_at'
});

export default User;