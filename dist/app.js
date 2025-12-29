"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = __importDefault(require("express"));
const morgan_1 = __importDefault(require("morgan"));
const dotenv_1 = __importDefault(require("dotenv"));
const productos_1 = __importDefault(require("./routes/productos"));
const ventas_1 = __importDefault(require("./routes/ventas"));
dotenv_1.default.config();
const app = (0, express_1.default)();
app.use((0, morgan_1.default)('dev'));
app.use(express_1.default.json());
app.use(express_1.default.urlencoded({ extended: true }));
app.use('/api/productos', productos_1.default);
app.use('/api/ventas', ventas_1.default);
app.get('/health', (req, res) => res.json({ ok: true }));
exports.default = app;
//# sourceMappingURL=app.js.map