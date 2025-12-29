"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
exports.getProductos = getProductos;
const pool_1 = __importDefault(require("../db/pool"));
async function getProductos() {
    let conn;
    try {
        conn = await pool_1.default.getConnection();
        const rows = await conn.query('CALL sp_obtener_productos()');
        // mariadb CALL returns array-like results; the first element is the result set
        return rows[0] ?? rows;
    }
    finally {
        if (conn)
            conn.release();
    }
}
//# sourceMappingURL=productosRepository.js.map