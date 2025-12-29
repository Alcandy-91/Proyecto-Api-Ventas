import mariadb from 'mariadb';
import dotenv from 'dotenv';

dotenv.config();

const pool = mariadb.createPool({
  host: process.env.DB_HOST || 'localhost',
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || '',
  database: process.env.gestion_ventas || 'test',
  port: Number(process.env.DB_PORT) || 3306,
  connectionLimit: 5,
});

export default pool;