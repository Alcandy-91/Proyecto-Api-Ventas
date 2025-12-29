# Gestion de Ventas - API REST (Node + TypeScript)

Estructura mínima creada para exponer procedimientos almacenados de MariaDB.

Endpoints:
- GET /api/productos -> llama `sp_obtener_productos`
- POST /api/ventas -> llama `sp_insertar_venta`
- GET /api/ventas/cliente/:id -> llama `sp_obtener_ventas_por_cliente`

Archivos importantes:
- `src/db/pool.ts` -> conexión con MariaDB (usa `mariadb` y variables de `.env`)
- `src/repositories/*` -> llamadas a SP
- `src/controllers/*` -> controladores
- `src/routes/*` -> rutas

Cómo usar:
1. Copia `.env.example` a `.env` y ajusta datos de conexión.
2. Instala dependencias: `npm install`
3. Instala dev deps: `npm install -D ts-node-dev ts-node @types/express @types/node`
4. Ejecuta en desarrollo: `npm run dev`
5. Compilar: `npm run build` y `npm start`

Notas:
- Asumí los nombres de los procedimientos almacenados (`sp_obtener_productos`, `sp_insertar_venta`, `sp_obtener_ventas_por_cliente`). Ajusta según tu base de datos.
- `insertarVenta` envía `detalles` como JSON string al procedimiento.
