"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.insertarVenta = insertarVenta;
exports.obtenerVentasPorCliente = obtenerVentasPorCliente;
const pool_1 = __importDefault(require("../db/pool"));
async function insertarVenta(input) {
    let conn;
    try {
        conn = await pool_1.default.getConnection();
        // Asumiendo que sp_insertar_venta recibe (clienteId, total, detalles_json)
        const detallesJson = JSON.stringify(input.detalles || {});
        const rows = await conn.query('CALL sp_insertar_venta(?, ?, ?)', [
            input.clienteId,
            input.total,
            detallesJson,
        ]);
        return rows[0] ?? rows;
    }
    finally {
        if (conn)
            conn.release();
    }
}
async function obtenerVentasPorCliente(clienteId) {
    let conn;
    try {
        conn = await pool_1.default.getConnection();
        const rows = await conn.query('CALL sp_obtener_ventas_por_cliente(?)', [clienteId]);
        return rows[0] ?? rows;
    }
    finally {
        if (conn)
            conn.release();
    }
}
//# sourceMappingURL=ventasRepository.js.map