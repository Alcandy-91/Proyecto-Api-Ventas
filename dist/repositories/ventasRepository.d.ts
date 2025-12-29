export interface VentaInput {
    clienteId: number;
    total: number;
    detalles: any;
}
export declare function insertarVenta(input: VentaInput): Promise<any>;
export declare function obtenerVentasPorCliente(clienteId: number): Promise<any>;
//# sourceMappingURL=ventasRepository.d.ts.map