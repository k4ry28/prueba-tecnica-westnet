import { sequelize } from './db.js';
import '../models/index.js';
import fs from 'fs';
import path from 'path';
import { fileURLToPath } from 'url';

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

export const syncDatabase = async () => {
  try {
    // Sincronizar todos los modelos con la base de datos
    // force: true eliminará las tablas existentes y las recreará
    // alter: true modificará las tablas existentes para que coincidan con los modelos
    await sequelize.sync({ force: true });
    console.log('Base de datos sincronizada exitosamente.');
    
    // Ejecutar scripts SQL de la carpeta mock
    await executeMockScripts();
    
  } catch (error) {
    console.error('Error al sincronizar la base de datos:', error);
  }
};

const executeMockScripts = async () => {
  try {
    const mockDir = path.join(__dirname, 'mock');
    
    // Orden de ejecución de los scripts SQL
    const scriptOrder = [
      'plan-type.sql',
      'category.sql', 
      'user.sql',
      'customers.sql',
      'connection.sql',
      'contract.sql',
      'ticket.sql'
    ];
    
    console.log('Ejecutando scripts SQL de la carpeta mock...');
    
    for (const scriptName of scriptOrder) {
      const scriptPath = path.join(mockDir, scriptName);
      
      if (fs.existsSync(scriptPath)) {
        console.log(`Ejecutando ${scriptName}...`);
        
        const sqlContent = fs.readFileSync(scriptPath, 'utf8');
        
        // Dividir el contenido en statements individuales
        const statements = sqlContent
          .split(';')
          .map(stmt => stmt.trim())
          .filter(stmt => {
            // Filtrar líneas vacías
            if (stmt.length === 0) return false;
            
            // Para statements multi-línea, verificar que tenga al menos una línea con código SQL
            const lines = stmt.split('\n');
            const hasValidSQL = lines.some(line => {
              const trimmedLine = line.trim();
              return trimmedLine.length > 0 && 
                     !trimmedLine.startsWith('--') && 
                     !trimmedLine.startsWith('/*') &&
                     !trimmedLine.startsWith('*');
            });
            
            return hasValidSQL;
          })
          .map(stmt => {
            // Limpiar comentarios de las líneas dentro del statement
            return stmt.split('\n')
              .filter(line => {
                const trimmedLine = line.trim();
                return trimmedLine.length > 0 && 
                       !trimmedLine.startsWith('--') &&
                       !trimmedLine.startsWith('/*') &&
                       !trimmedLine.startsWith('*');
              })
              .join('\n');
          })
          .filter(stmt => stmt.trim().length > 0); // Filtrar statements vacíos después de limpiar comentarios
        
        // Ejecutar cada statement
        for (const statement of statements) {
          if (statement.trim()) {
            try {
              await sequelize.query(statement);
            } catch (error) {
              // Ignorar errores de duplicados o constraint violations
              if (!error.message.includes('UNIQUE constraint failed') && 
                  !error.message.includes('duplicate key') &&
                  !error.message.includes('already exists')) {
                console.warn(`Advertencia en ${scriptName}:`, error.message);
              }
            }
          }
        }
        
        console.log(`✓ ${scriptName} ejecutado exitosamente`);
      } else {
        console.warn(`⚠ Archivo ${scriptName} no encontrado`);
      }
    }
    
    console.log('✓ Todos los scripts SQL ejecutados exitosamente');
    
  } catch (error) {
    console.error('Error al ejecutar scripts SQL:', error);
  }
};

// Si se ejecuta directamente este archivo
if (import.meta.url === `file://${process.argv[1]}`) {
  syncDatabase();
}
