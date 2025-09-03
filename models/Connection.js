import { DataTypes } from 'sequelize';
import { sequelize } from '../database/db.js';

const Connection = sequelize.define('Connection', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  customer_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: 'customer',
      key: 'id'
    }
  },
  status: {
    type: DataTypes.ENUM('enabled', 'disabled', 'forced'),
    allowNull: false,
    defaultValue: 'enabled'
  },
  ip: {
    type: DataTypes.STRING(15), // IPv4 
    allowNull: true
  },
  node: {
    type: DataTypes.STRING(100),
    allowNull: true
  },
  technology: {
    type: DataTypes.ENUM('Wireless', 'FTTH'),
    allowNull: true
  },
  created_at: {
    type: DataTypes.DATE,
    allowNull: false,
    defaultValue: new Date()
  },
  updated_at: {
    type: DataTypes.DATE,
    allowNull: false,
    defaultValue: new Date()
  }
}, {
  tableName: 'connection',
  timestamps: false,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  hooks: {
    beforeCreate: (connection) => {
      connection.created_at = new Date();
      connection.updated_at = new Date();
    },
    beforeUpdate: (connection) => {
      connection.updated_at = new Date();
    }
  }
});

export default Connection;
