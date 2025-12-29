import { Request, Response } from 'express';
import { insertarVenta, obtenerVentasPorCliente } from '../repositories/ventasRepository';

export async function createVenta(req: Request, res: Response) {
  try {
    const input = req.body;
    if (!input || !input.clienteId || !input.total) {
      return res.status(400).json({ ok: false, error: 'Faltan campos obligatorios' });
    }
    const result = await insertarVenta(input);
    res.status(201).json({ ok: true, data: result });
  } catch (err) {
    console.error(err);
    res.status(500).json({ ok: false, error: 'Error al insertar la venta' });
  }
}

export async function listVentasByCliente(req: Request, res: Response) {
  try {
    const clienteId = Number(req.params.id);
    if (Number.isNaN(clienteId)) return res.status(400).json({ ok: false, error: 'ID de cliente inválido' });
    const ventas = await obtenerVentasPorCliente(clienteId);
    res.json({ ok: true, data: ventas });
  } catch (err) {
    console.error(err);
    res.status(500).json({ ok: false, error: 'Error al obtener ventas' });
  }
}