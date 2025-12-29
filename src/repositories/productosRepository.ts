import pool from '../db/pool';

export async function getProductos() {
  let conn;
  try {
    conn = await pool.getConnection();
    const rows = await conn.query('CALL sp_obtener_productos()');
    // mariadb CALL returns array-like results; the first element is the result set
    return rows[0] ?? rows;
  } finally {
    if (conn) conn.release();
  }
}