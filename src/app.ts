import express from 'express';
import morgan from 'morgan';
import dotenv from 'dotenv';
import productosRouter from './routes/productos';
import ventasRouter from './routes/ventas';

dotenv.config();

const app = express();

app.use(morgan('dev'));
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

app.use('/api/productos', productosRouter);
app.use('/api/ventas', ventasRouter);

app.get('/health', (req, res) => res.json({ ok: true }));

export default app;