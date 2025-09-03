import { DataTypes } from 'sequelize';
import { sequelize } from '../database/db.js';

const Category = sequelize.define('Category', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  name: {
    type: DataTypes.STRING(100),
    allowNull: false,
    unique: true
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
  tableName: 'category',
  timestamps: false,
  createdAt: 'created_at',
  updatedAt: 'updated_at',
  hooks: {
    beforeCreate: (category) => {
      category.created_at = new Date();
      category.updated_at = new Date();
    },
    beforeUpdate: (category) => {
      category.updated_at = new Date();
    }
  }
});

export default Category;
