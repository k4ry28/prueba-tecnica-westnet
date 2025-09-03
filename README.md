<p align='center'>
    <img width='300' src='https://westnet.com.ar/assets/img/logo.png'>
</p>

<h2 align='center'>
Prueba Tecnica
</h2>

Esta es una prueba tecnica para la empresa Westnet, para el cargo de Frontend Developer.

## 📦 Backend
Se provee un backend con express muy simple para obtener los datos necesarios.

## 📋 Consignas

1. Crear una aplicación web con Next.js que consuma el backend que se provee.
2. Se debe realizar una vista que muestre el listado de tickets de clientes.
3. Se debe realizar una vista que muestre el detalle de un ticket de cliente.
4. Una vez finalizado el frontend se debe enviar el link del repositorio a la empresa para su revisión.

## 🔍 Funcionalidades Básicas

- Desarrollar una vista que muestre el listado de tickets:
    - El nombre y ID del cliente.
    - El ID del ticket.
    - La fecha de creación del ticket.
    - El estado del ticket.
    - La categoría del ticket.
    - Autor del ticket.
    - Asignado al ticket.
    - El botón o enlace para ver el detalle del ticket.
- Desarrollar una vista que muestre el detalle de un ticket:
    - El ID del ticket.
    - Autor del ticket.
    - Asignado al ticket.
    - La fecha de creación del ticket.
    - El estado del ticket.
    - La categoría del ticket.
    - El nombre y ID del cliente.
    - Datos básicos del cliente.
    - El estado de cuenta y conexion del cliente.
    - Descripcion del ticket (es el primer comentario del ticket).
    - Comentarios del ticket.

## ⚠️ Recomendaciones

1. Se debe usar Next.js para la creación de la aplicación.
2. Se puede usar Tailwind CSS o librerias de componentes como Chakra UI para el diseño de la aplicación.
3. Se debe usar TypeScript para el desarrollo de la aplicación.
4. Para la vista del ticket se puede hacer en una ventana modal, un desplegable, una nueva pestaña, o combinacion de estas. Por ejemplo se puede mostrar algunos detalles más importantes del ticket en un modal, y el resto de información en la vista de detalle de un ticket.
5. Todas las vistas deben ser responsive, para que se vean correctamente en dispositivos de diferentes tamaños.

## ⚙️ Instalación

1. Descargar el archivo zip del repositorio en tu maquina local y descomprimirlo.
2. Entrar a la carpeta del proyecto.
3. Ejecutar el comando `npm install` para instalar las dependencias. Utilizar node +20.
4. Crear la base de datos con el nombre `db-test.sqlite` en la carpeta database como se muestra a continuación:
    ```md
    ├── bin/
    ├── controllers/
    ├── database/
    |   ├── mock/
    |   ├── db-test.sqlite
    |   ├── db.js
    ├── models/
    ```
4. Ejecutar el comando `npm run sync-db` para sincronizar la base de datos
5. Ejecutar el comando `npm run start` para iniciar el servidor

## 🔧 Ejecucion

1. Ejecutar el comando `npm run start` para iniciar el servidor
2. Hacer peticiones a la api en la url `http://localhost:3002/api`

## 🔗 Endpoints Disponibles

- `GET /tickets` - Obtener todos los tickets
- `GET /tickets/:id` - Obtener un ticket por id
- `POST /tickets` - Crear un nuevo ticket
- `PATCH /tickets/:id` - Actualizar un ticket
- `GET /tickets/:id/comments` - Obtener todos los comentarios de un ticket
- `POST /tickets/:id/comments` - Crear un nuevo comentario para un ticket
- `GET /categories` - Obtener todas las categorias
- `GET /customers` - Obtener todos los clientes
- `GET /customers/:id` - Obtener un cliente por id
- `GET /users` - Obtener todos los usuarios
- `GET /users/:id` - Obtener un usuario por id
- `POST /auth/login` - Iniciar sesión

## 🔥 Puntos extras

- Se puede agregar un login para acceder a la aplicación (cambiar pass de usuarios).
- Se puede agregar un buscador para filtrar los tickets por nombre del cliente o categoria del ticket.
- Se puede agregar la funcionalidad de poder mostrar u ocultar columnas en el listado de tickets.
- Se puede agregar la funcionalidad de crear un nuevo ticket.
- Se puede agregar la funcionalidad de actualizar un ticket o agregar un comentario al ticket.

## 📎 Comentarios

Se agrega la colección de Postman para las peticiones a la api. Solo se debe importar la colección en Postman y se puede usar para probar las peticiones a la api.
El archivo se encuentra en la carpeta `postman/API_Prueba_Tecnica_Westnet.postman_collection.json`.

Si se encuentra algun error en el codigo, por favor avisar.

## 📝 Notas

Todos los datos de la base de datos son ficticios, solo se debe usar para pruebas.

## 🍀 Exitos!! 