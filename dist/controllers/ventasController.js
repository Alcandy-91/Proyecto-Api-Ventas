"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
exports.createVenta = createVenta;
exports.listVentasByCliente = listVentasByCliente;
const ventasRepository_1 = require("../repositories/ventasRepository");
async function createVenta(req, res) {
    try {
        const input = req.body;
        if (!input || !input.clienteId || !input.total) {
            return res.status(400).json({ ok: false, error: 'Faltan campos obligatorios' });
        }
        const result = await (0, ventasRepository_1.insertarVenta)(input);
        res.status(201).json({ ok: true, data: result });
    }
    catch (err) {
        console.error(err);
        res.status(500).json({ ok: false, error: 'Error al insertar la venta' });
    }
}
async function listVentasByCliente(req, res) {
    try {
        const clienteId = Number(req.params.id);
        if (Number.isNaN(clienteId))
            return res.status(400).json({ ok: false, error: 'ID de cliente inválido' });
        const ventas = await (0, ventasRepository_1.obtenerVentasPorCliente)(clienteId);
        res.json({ ok: true, data: ventas });
    }
    catch (err) {
        console.error(err);
        res.status(500).json({ ok: false, error: 'Error al obtener ventas' });
    }
}
//# sourceMappingURL=ventasController.js.map