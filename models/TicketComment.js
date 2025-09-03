import { DataTypes } from 'sequelize';
import { sequelize } from '../database/db.js';

const TicketComment = sequelize.define('TicketComment', {
  id: {
    type: DataTypes.INTEGER,
    primaryKey: true,
    autoIncrement: true
  },
  ticket_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: 'ticket',
      key: 'id'
    }
  },
  comment: {
    type: DataTypes.TEXT,
    allowNull: false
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
  status: {
    type: DataTypes.ENUM('nuevo', 'en espera', 'cerrado (resuelto)', 'cerrado (no resuelto)', 'en curso'),
    allowNull: false,
    defaultValue: 'nuevo'
  },
  category_id: {
    type: DataTypes.INTEGER,
    allowNull: false,
    references: {
      model: 'category',
      key: 'id'
    }
  },
  created_at: {
    type: DataTypes.DATE,
    allowNull: false,
    defaultValue: new Date()
  }
}, {
  tableName: 'ticket_comment',
  timestamps: false,
  createdAt: 'created_at',
  updatedAt: false,
  hooks: {
    beforeCreate: (ticketComment) => {
      ticketComment.created_at = new Date();
    },
  }
});

export default TicketComment;