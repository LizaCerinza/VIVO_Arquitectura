# Guía visual de diagramas VIVO

Los diagramas actuales viven dentro de cada `.md` en bloques `mermaid`. GitHub renderiza Mermaid de forma nativa; no se requiere importar JavaScript de terceros ni instalar paquetes en el repositorio para leerlos. La tipografía declarada es `Inter, Segoe UI, Arial, sans-serif`: se usa la primera fuente disponible; GitHub puede aplicar su propia configuración. Los pictogramas Unicode son opcionales, con rótulos textuales completos para que el diagrama siga siendo legible cuando falte un glifo.

**Convención:** azul = aplicaciones y componentes; verde azulado = datos; verde = controles; violeta = dependencias externas; gris = actores; naranja = riesgo/estado bloqueado. El color no es el único indicador: los rótulos indican responsabilidad y flujo.

Para revisar: abrir los Markdown en GitHub tras subir cambios o usar una extensión local de Markdown compatible con Mermaid. Si el motor de la vista ignora la configuración de tema, el diagrama mantiene los textos y relaciones. Las fuentes DOT y SVG previas se conservan como historial, no como respaldo actualizado ni fuente canónica. Las tablas descriptivas son el respaldo textual. El modelo Structurizr permanece como alternativa editable de C4 y debe validarse con su motor. No se afirma haber renderizado Mermaid en GitHub ni ejecutado Structurizr en esta revisión.

| Vista | Archivo |
|---|---|
| Escenarios principales y complementarios | [Punto 3](03_Escenarios_de_Atributos_de_Calidad/03_Escenarios_de_Atributos_de_Calidad.md) |
| Tácticas | [Punto 4](04_Tacticas_y_Patrones/04_Tacticas_y_Patrones.md) |
| C4, secuencia y despliegue | [Punto 5.4](05_Diseno_de_Arquitectura_ADD/5.4_Arquitectura_Refinada_C4/5.4_Arquitectura_Refinada_C4.md) |
| Árbol de utilidad | [Punto 8](08_Evaluacion_de_Arquitectura/08_Evaluacion_de_Arquitectura.md) |
