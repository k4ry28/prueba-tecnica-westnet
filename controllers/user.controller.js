import User from '../models/User.js';

/* Obtener todos los usuarios 
*
* @route GET /api/users
* @returns {Object} - Los usuarios
*/
export const getUsers = async (req, res) => {
  try {
    const users = await User.findAll({
      attributes: ['id', 'name', 'role', 'email']
    });
    
    res.json(users);
  } catch (error) {
    res.status(500).json({ error: 'Error al obtener los usuarios' });
  }
};

/* Obtener un usuario por id 
*
* @route GET /api/users/:id
* @param {integer} id - El id del usuario
* @returns {Object} - El usuario
*/
export const getUserById = async (req, res) => {
  try {
    if (!req.params.id || isNaN(req.params.id)) {
      return res.status(400).json({ error: 'El id del usuario es requerido' });
    }

    const user = await User.findByPk(req.params.id, {
      attributes: ['id', 'name', 'role', 'email']
    });

    res.json(user);
  } catch (error) {
    res.status(500).json({ error: 'Error al obtener el usuario' });
  }
};
