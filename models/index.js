import Customer from './Customer.js';
import Category from './Category.js';
import User from './User.js';
import Ticket from './Ticket.js';
import Connection from './Connection.js';
import Contract from './Contract.js';
import PlanType from './PlanType.js';
import TicketComment from './TicketComment.js';

// Definir las relaciones entre modelos

// Customer - Ticket (1:N)
Customer.hasMany(Ticket, { foreignKey: 'customer_id' });
Ticket.belongsTo(Customer, { foreignKey: 'customer_id' });

// Customer - Connection (1:1)
Customer.hasOne(Connection, { foreignKey: 'customer_id' });
Connection.belongsTo(Customer, { foreignKey: 'customer_id' });

// Customer - Contract (1:1)
Customer.hasOne(Contract, { foreignKey: 'customer_id' });
Contract.belongsTo(Customer, { foreignKey: 'customer_id' });

// Category - Ticket (1:N)
Category.hasMany(Ticket, { foreignKey: 'category_id' });
Ticket.belongsTo(Category, { foreignKey: 'category_id' });

// User - Ticket (como autor) (1:N)
User.hasMany(Ticket, { foreignKey: 'author_id', as: 'AuthoredTickets' });
Ticket.belongsTo(User, { foreignKey: 'author_id', as: 'Author' });

// User - Ticket (como asignado) (1:N)
User.hasMany(Ticket, { foreignKey: 'assigned_id', as: 'AssignedTickets' });
Ticket.belongsTo(User, { foreignKey: 'assigned_id', as: 'AssignedUser' });

// PlanType - Contract (1:1)
PlanType.hasOne(Contract, { foreignKey: 'plan_type_id' });
Contract.belongsTo(PlanType, { foreignKey: 'plan_type_id' });

// User - TicketComment (1:N)
User.hasMany(TicketComment, { foreignKey: 'author_id', as: 'AuthorComments' });
TicketComment.belongsTo(User, { foreignKey: 'author_id', as: 'Author' });

// User - TicketComment (1:N)
User.hasMany(TicketComment, { foreignKey: 'assigned_id', as: 'AssignedComments' });
TicketComment.belongsTo(User, { foreignKey: 'assigned_id', as: 'AssignedUser' });

// Ticket - TicketComment (1:N)
Ticket.hasMany(TicketComment, { foreignKey: 'ticket_id' });
TicketComment.belongsTo(Ticket, { foreignKey: 'ticket_id' });

// Category - TicketComment (1:N)
Category.hasMany(TicketComment, { foreignKey: 'category_id' });
TicketComment.belongsTo(Category, { foreignKey: 'category_id' });


export {
  Customer,
  Category,
  User,
  Ticket,
  TicketComment,
  Connection,
  Contract,
  PlanType
};
