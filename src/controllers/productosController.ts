import { Request, Response } from 'express';
import { getProductos } from '../repositories/productosRepository';

export async function listProductos(req: Request, res: Response) {
  try {
    const productos = await getProductos();
    res.json({ ok: true, data: productos });
  } catch (err) {
    console.error(err);
    res.status(500).json({ ok: false, error: 'Error al obtener productos' });
  }
}