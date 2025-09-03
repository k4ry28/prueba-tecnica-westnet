import TicketComment from '../models/TicketComment.js';
import { User, Ticket, Category } from '../models/index.js';

/* Obtener todos los comentarios de un ticket 
*
* @route GET /api/tickets/:id/comments
* @param {integer} id - El id del ticket
* @returns {Object} - Los comentarios del ticket
*/
export const getTicketCommentsByTicketId = async (req, res) => {
  try {
    if (!req.params.id || isNaN(req.params.id)) {
      return res.status(400).json({ error: 'El id del ticket es requerido' });
    }

    const ticketComments = await TicketComment.findAll({
      where: { ticket_id: req.params.id },
      include: [
        { model: User, as: 'Author', attributes: ['name'] },
        { model: User, as: 'AssignedUser', attributes: ['name'] },
        { model: Ticket, attributes: ['status'] },
        { model: Category, attributes: ['name'] }
      ]
    });
    res.json(ticketComments);
  } catch (error) {
    res.status(500).json({ error: 'Error al obtener el comentario de los tickets' });
  }
};

/* Crear un comentario de un ticket 
*
* @route POST /api/tickets/:id/comments
* @param {integer} id - El id del ticket
* @body {integer} author_id - El id del autor del comentario
* @body {string} comment - El comentario del ticket
* @returns {Object} - El comentario del ticket
*/
export const createTicketCommentByTicketId = async (req, res) => {
  try {
    if (!req.params.id || isNaN(req.params.id)) {
      return res.status(400).json({ error: 'El id del ticket es requerido' });
    }
    else if (!req.body.author_id) {
      return res.status(400).json({ error: 'El id del autor del comentario es requerido' });
    }

    const ticket = await Ticket.findByPk(req.params.id);
    const user = await User.findByPk(req.body.author_id);

    if (!ticket) {
      return res.status(404).json({ error: 'Ticket no encontrado' });
    }
    else if (!user) {
      return res.status(404).json({ error: 'Usuario no encontrado' });
    }

    const ticketComment = await TicketComment.create({
      ...req.body,
      ticket_id: ticket.id,
      assigned_id: ticket.assigned_id,
      category_id: ticket.category_id,
      status: ticket.status
    });
    
    res.json(ticketComment);
  } catch (error) {
    console.error(error);
    res.status(500).json({ error: 'Error al crear el comentario de los tickets' });
  }
};
