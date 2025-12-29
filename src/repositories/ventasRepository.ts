import pool from '../db/pool';

export interface VentaInput {
  clienteId: number;
  total: number;
  detalles: any; // puede ser un JSON con detalle de productos
}

export async function insertarVenta(input: VentaInput) {
  let conn;
  try {
    conn = await pool.getConnection();
    // Asumiendo que sp_insertar_venta recibe (clienteId, total, detalles_json)
    const detallesJson = JSON.stringify(input.detalles || {});
    const rows = await conn.query('CALL sp_insertar_venta(?, ?, ?)', [
      input.clienteId,
      input.total,
      detallesJson,
    ]);
    return rows[0] ?? rows;
  } finally {
    if (conn) conn.release();
  }
}

export async function obtenerVentasPorCliente(clienteId: number) {
  let conn;
  try {
    conn = await pool.getConnection();
    const rows = await conn.query('CALL sp_obtener_ventas_por_cliente(?)', [clienteId]);
    return rows[0] ?? rows;
  } finally {
    if (conn) conn.release();
  }
}