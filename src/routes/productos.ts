import { Router } from 'express';
import { listProductos } from '../controllers/productosController';

const router = Router();

router.get('/', listProductos);

export default router;