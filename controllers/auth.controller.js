import User from '../models/User.js';

/* Iniciar sesión
*
* @route POST /api/auth/login
* @param {string} email - El email del usuario
* @param {string} password - La contraseña del usuario
* @returns {Object} - El usuario
*/
export const login = async (req, res) => {
  try {
    if (!req.body.email || !req.body.password) {
      return res.status(400).json({ error: 'El email y la contraseña son requeridos' });
    }

    const { email, password } = req.body;

    const user = await User.findOne({ where: { email, password }, attributes: ['id', 'name', 'role', 'email'] });

    if (!user) {
      return res.status(401).json({ error: 'Usuario o contraseña incorrectos' });
    }

    res.json({ user });
  } catch (error) {
    res.status(500).json({ error: 'Error al iniciar sesión' });
  }
};