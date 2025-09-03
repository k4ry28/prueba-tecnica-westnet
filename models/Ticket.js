import { DataTypes } from 'sequelize';
import { sequelize } from '../database/db.js';

const Ticket = sequelize.define('Ticket', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  category_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: 'category',
      key: 'id'
    }
  },
  author_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: 'user',
      key: 'id'
    }
  },
  assigned_id: {
    type: DataTypes.INTEGER,
    allowNull: true,
    references: {
      model: 'user',
      key: 'id'
    }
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
    type: DataTypes.ENUM('nuevo', 'en espera', 'cerrado (resuelto)', 'cerrado (no resuelto)', 'en curso'),
    allowNull: false,
    defaultValue: 'nuevo'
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
  },
  closed_at: {
    type: DataTypes.DATE,
    allowNull: true
  }
}, {
  tableName: 'ticket',
  timestamps: false,
  hooks: {
    beforeCreate: (ticket) => {
      ticket.created_at = new Date();
      ticket.updated_at = new Date();
    },
    beforeUpdate: (ticket) => {
      ticket.updated_at = new Date();
    }
  }
});

export default Ticket;
