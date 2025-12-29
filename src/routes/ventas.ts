import { Router } from 'express';
import { createVenta, listVentasByCliente } from '../controllers/ventasController';

const router = Router();

router.post('/', createVenta);
router.get('/cliente/:id', listVentasByCliente);

export default router;