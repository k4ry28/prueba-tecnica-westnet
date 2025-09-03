import { DataTypes } from 'sequelize';
import { sequelize } from '../database/db.js';

const PlanType = sequelize.define('PlanType', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  name: {
    type: DataTypes.STRING(100),
    allowNull: false
  },
  is_active: {
    type: DataTypes.BOOLEAN,
    allowNull: false,
    defaultValue: true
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
  tableName: 'plan_type',
  timestamps: false,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  hooks: {
    beforeCreate: (planType) => {
      planType.created_at = new Date();
      planType.updated_at = new Date();
    },
    beforeUpdate: (planType) => {
      planType.updated_at = new Date();
    }
  }
});

export default PlanType;