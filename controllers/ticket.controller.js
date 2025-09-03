import { Ticket, Category, User, TicketComment, Customer, Connection, Contract, PlanType } from '../models/index.js';
import { sequelize } from '../database/db.js';

/* Obtener todos los tickets 
*
* @route GET /api/tickets
* @returns {Object} - Los tickets
*/
export const getTickets = async (req, res) => {
  try {
    const tickets = await Ticket.findAll({
      include: [
        { model: User, as: 'Author', attributes: ['name'] },
        { model: User, as: 'AssignedUser', attributes: ['name'] },
        { model: Customer, attributes: ['name', 'lastname', 'address', 'geolocation'] },
        { model: Category, attributes: ['name'] }
      ]
    });
    res.json(tickets);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Error al obtener los tickets' });
  }
};

/* Obtener un ticket por id 
*
* @route GET /api/tickets/:id
* @param {integer} id - El id del ticket
* @returns {Object} - El ticket
*/
export const getTicketById = async (req, res) => {
  try {
    if (!req.params.id || isNaN(req.params.id)) {
      return res.status(400).json({ error: 'El id del ticket es requerido' });
    }

    const ticket = await Ticket.findByPk(req.params.id, {
      include: [
        { model: User, as: 'Author', attributes: ['name'] },
        { model: User, as: 'AssignedUser', attributes: ['name'] },
        { model: 
          Customer, 
          attributes: ['name', 'lastname', 'address', 'geolocation'], 
          include: [
            { model: Connection, attributes: ['status', 'ip', 'node', 'technology'] },
            { model: Contract, attributes: ['status'], include: [
                { model: PlanType, attributes: ['name'] }
              ] 
            }
          ] 
        },
        { model: Category, attributes: ['name'] }
      ]
    });
    
    if (!ticket) {
      return res.status(404).json({ error: 'Ticket no encontrado' });
    }
    
    res.json(ticket);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Error al obtener el ticket' });
  }
};

/* Crear un ticket 
*
* @route POST /api/tickets
* @body {integer} author_id - El id del autor del ticket
* @body {integer} assigned_id - El id del usuario asignado al ticket
* @body {integer} category_id - El id de la categoría del ticket
* @body {integer} customer_id - El id del cliente del ticket
* @body {string} comment - La descripcion del ticket
* @returns {Object} - El ticket
*/
export const createTicket = async (req, res) => {
  const t = await sequelize.transaction();
  try {
    if (!req.body.comment || !req.body.author_id || !req.body.assigned_id || !req.body.category_id || !req.body.customer_id) {
      return res.status(400).json({ error: 'Los campos comment, author_id, assigned_id, category_id y customer_id son requeridos' });
    }

    const ticket = await Ticket.create(req.body, { transaction: t });

    const ticketComment = await TicketComment.create({
      comment: req.body.comment,
      author_id: req.body.author_id,
      assigned_id: req.body.assigned_id,
      category_id: req.body.category_id,
      ticket_id: ticket.id,
      status: ticket.status
    }, { transaction: t });

    await t.commit();
    res.json({ ticket, ticketComment });
  } catch (error) {
    await t.rollback();
    res.status(500).json({ error: 'Error al crear el ticket' });
  }
};

/* Actualizar un ticket 
*
* @route PATCH /api/tickets/:id
* @param {integer} id - El id del ticket
* @body {string} comment - El comentario del ticket (requerido)
* @body {string} status - El estado del ticket (opcional)
* @body {integer} assigned_id - El id del usuario asignado al ticket (opcional)
* @body {integer} category_id - El id de la categoría del ticket (opcional)
* @returns {Object} - El ticket y el comentario del ticket
*/
export const updateTicket = async (req, res) => {
  const t = await sequelize.transaction();
  try {
    if (!req.params.id || isNaN(req.params.id)) {
      return res.status(400).json({ error: 'El id del ticket es requerido' });
    }
    else if (!req.body.comment) {
      return res.status(400).json({ error: 'El comentario es requerido' });
    }

    if (req.body.status === 'cerrado (resuelto)' || req.body.status === 'cerrado (no resuelto)') {
      req.body.closed_at = new Date();
    }
    req.body.updated_at = new Date();

    await Ticket.update(req.body, { where: { id: req.params.id }, transaction: t });
    const ticket = await Ticket.findByPk(req.params.id, { transaction: t });
    
    let ticketComment = null;

    if (req.body.comment) {
      ticketComment = await TicketComment.create({
        comment: req.body.comment,
        author_id: ticket.author_id,
        assigned_id: ticket.assigned_id,
        category_id: ticket.category_id,
        ticket_id: ticket.id,
        status: ticket.status
      }, { transaction: t });
    }

    await t.commit();
    res.json({ ticket, ticketComment });
  } catch (error) {
    console.error(error);
    await t.rollback();
    res.status(500).json({ error: 'Error al actualizar el ticket' });
  }
};
