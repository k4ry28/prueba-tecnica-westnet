import { Router } from 'express';
import * as ticketController from '../controllers/ticket.controller.js';
import * as userController from '../controllers/user.controller.js';
import * as categoryController from '../controllers/category.controller.js';
import * as customerController from '../controllers/customer.controller.js';
import * as ticketCommentController from '../controllers/ticket-comment.controller.js';

const router = Router();

/* Obtener todos los tickets */
router.get('/tickets', ticketController.getTickets);
router.get('/tickets/:id', ticketController.getTicketById);
router.post('/tickets', ticketController.createTicket);
router.patch('/tickets/:id', ticketController.updateTicket);

/* Obtener todos los comentarios de un ticket */
router.get('/tickets/:id/comments', ticketCommentController.getTicketCommentsByTicketId);
router.post('/tickets/:id/comments', ticketCommentController.createTicketCommentByTicketId);

/* Obtener todos los usuarios */
router.get('/users', userController.getUsers);
router.get('/users/:id', userController.getUserById);

/* Obtener todas las categorias */
router.get('/categories', categoryController.getCategories);

/* Obtener todos los clientes */
router.get('/customers', customerController.getCustomers);
router.get('/customers/:id', customerController.getCustomerById);

export default router;
