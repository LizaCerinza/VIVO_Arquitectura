# Plan · Recepción de solicitud

**Secuencia de implementación:**

1. Definir contrato de webhook y firma.
2. Persistir evento y trabajo en una transacción (tabla de trabajos).
3. Deduplicar por proveedor/ID.
4. Separar ACK, descarga y reenvío.
5. Probar caída y expiración.

**Verificación:** pruebas de RNDC caído, falla de BD o almacén, duplicados y concurrencia y enlace vencido. Revisar [especificación](spec.md) y [tareas](tasks.md).

---
[Volver al índice general](../../README.md)
