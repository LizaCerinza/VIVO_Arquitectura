# Guía visual

Todos los diagramas de la entrega son SVG estáticos y autónomos, referenciados desde los Markdown con rutas relativas. Se visualizan en GitHub y en el portal local sin Mermaid, CDN, extensiones ni dependencias de ejecución. Los iconos son vectoriales y los rótulos usan Inter, Segoe UI, Arial o la fuente disponible. El color distingue actores, aplicaciones, datos, controles, sistemas externos y excepciones; cada elemento tiene rótulo textual.

- [Escenarios](03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) y [tácticas](04_Tacticas_y_Patrones/04_Tacticas_y_Patrones.md).
- [C4, secuencia y despliegue](05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/5.4_Arquitectura_Refinada_C4.md).
- [Estados](05_Diseno_de_Arquitectura_ADD/5.5_Estados_Interfaces_y_Datos.md), [riesgos](07_Analisis_de_Riesgos/Matriz_de_Riesgos.md) y [árbol de utilidad](08_Evaluacion_de_Arquitectura/08_Evaluacion_de_Arquitectura.md).

Los diagramas de escenarios del Punto 3 siguen la figura de seis partes vista en clase (Bass, Clements & Kazman) y se generan con 03_Escenarios_de_Atributos_de_Calidad/diagramas/generar_escenarios.js (node generar_escenarios.js). Los diagramas de tácticas del Punto 4 se generan con 04_Tacticas_y_Patrones/diagramas/generar_tacticas.js y usan los mismos IDs de sus tablas. Las vistas C4 (contexto, contenedores, componentes, dinámica y despliegue en AWS) se modelan en Structurizr DSL (05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/workspace.dsl) y sus SVG se exportan desde Structurizr Playground. Los archivos DOT quedan solo para el diagrama ADD y el de estados. El portal enlaza los SVG y permite abrirlos en tamaño completo. La presentación local usa los mismos diagramas.

---
[Volver al índice general](README.md)
