#!/usr/bin/env node

import { syncDatabase } from '../database/sync.js';

console.log('Iniciando sincronización de la base de datos...');

syncDatabase()
  .then(() => {
    console.log('Sincronización completada exitosamente.');
    process.exit(0);
  })
  .catch((error) => {
    console.error('Error durante la sincronización:', error);
    process.exit(1);
  });
