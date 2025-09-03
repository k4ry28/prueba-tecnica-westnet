import Customer from '../models/Customer.js';
import Connection from '../models/Connection.js';
import Contract from '../models/Contract.js';
import PlanType from '../models/PlanType.js';

/* Obtener todos los clientes 
*
* @route GET /api/customers
* @returns {Object} - Los clientes
*/
export const getCustomers = async (req, res) => {
  try {
    const customers = await Customer.findAll({
      attributes: ['id', 'name', 'lastname', 'address', 'geolocation'],
      include: [
        { model: Connection, attributes: ['status', 'ip', 'node', 'technology'] },
        { model: 
          Contract, 
          attributes: ['status'], 
          include: [
            { model: PlanType, attributes: ['name'] }
          ] 
        }
      ]
    });
    res.json(customers);
  } catch (error) {
    res.status(500).json({ error: 'Error al obtener los clientes' });
  }
};

/* Obtener un cliente por id 
*
* @route GET /api/customers/:id
* @param {integer} id - El id del cliente
* @returns {Object} - El cliente
*/
export const getCustomerById = async (req, res) => {
  try {
    if (!req.params.id || isNaN(req.params.id)) {
      return res.status(400).json({ error: 'El id del cliente es requerido' });
    }

    const customer = await Customer.findByPk(req.params.id, {
      attributes: ['id', 'name', 'lastname', 'address', 'geolocation'],
      include: [
        { model: Connection, attributes: ['status', 'ip', 'node', 'technology'] },
        { model: Contract, attributes: ['status'], include: [
          { model: PlanType, attributes: ['name'] }
        ] }
      ]
    });
    res.json(customer);
  } catch (error) {
    res.status(500).json({ error: 'Error al obtener el cliente' });
  }
};