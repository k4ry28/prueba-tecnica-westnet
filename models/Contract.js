import { DataTypes } from 'sequelize';
import { sequelize } from '../database/db.js';

const Contract = sequelize.define('Contract', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  status: {
    type: DataTypes.ENUM('active', 'low-process', 'low', 'draft', 'disabled'),
    allowNull: false,
    defaultValue: 'draft'
  },
  customer_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: 'customer',
      key: 'id'
    }
  },
  plan_type_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: 'plan_type',
      key: 'id'
    }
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
  tableName: 'contract',
  timestamps: false,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  hooks: {
    beforeCreate: (contract) => {
      contract.created_at = new Date();
      contract.updated_at = new Date();
    },
    beforeUpdate: (contract) => {
      contract.updated_at = new Date();
    }
  }
});

export default Contract;
