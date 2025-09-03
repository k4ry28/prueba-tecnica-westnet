import Category from '../models/Category.js';

/* Obtener todas las categorias 
*
* @route GET /api/categories
* @returns {Object} - Las categorias
*/
export const getCategories = async (req, res) => {
  try {
    const categories = await Category.findAll({
      attributes: ['id', 'name'],
      order: [['id', 'ASC']]
    });
    res.json(categories);
  } catch (error) {
    res.status(500).json({ error: 'Error al obtener las categorias' });
  }
};
