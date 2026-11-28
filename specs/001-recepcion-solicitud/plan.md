# Plan · Recepción de solicitud

**Secuencia de implementación:**

1. Definir contrato de webhook y firma.
2. Persistir evento y trabajo en una transacción.
3. Deduplicar por proveedor/ID.
4. Separar ACK, descarga y reenvío.
5. Probar caída y expiración.

**Verificación:** VAL-01/04/05/14. Revisar [especificación](spec.md) y [tareas](tasks.md).

---
[Volver al índice general](../../README.md)
