"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.listProductos = listProductos;
const productosRepository_1 = require("../repositories/productosRepository");
async function listProductos(req, res) {
    try {
        const productos = await (0, productosRepository_1.getProductos)();
        res.json({ ok: true, data: productos });
    }
    catch (err) {
        console.error(err);
        res.status(500).json({ ok: false, error: 'Error al obtener productos' });
    }
}
//# sourceMappingURL=productosController.js.map