"use strict";
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = require("express");
const ventasController_1 = require("../controllers/ventasController");
const router = (0, express_1.Router)();
router.post('/', ventasController_1.createVenta);
router.get('/cliente/:id', ventasController_1.listVentasByCliente);
exports.default = router;
//# sourceMappingURL=ventas.js.map