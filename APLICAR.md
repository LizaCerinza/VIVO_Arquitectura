# Incorporar esta versión a GitHub

Esta carpeta es una actualización preparada localmente porque la conexión autenticada a GitHub rechazó la cuenta vinculada. **No se creó rama, commit ni PR remoto.** Se reconstruyó según la estructura observada en `main` (commit `ca39b5cce609f4a09cc8efa7e2418022e699d09b`, revisión anterior); el estado remoto actual no pudo verificarse. No reemplazar cambios posteriores sin compararlos.

1. Clonar o actualizar una copia autenticada del repositorio y comprobar `git status` y `git log -1`.
2. Crear una rama independiente: `git switch -c ajustes-negocio-vivo` (si existe, escoger otro nombre).
3. Copiar los contenidos de esta carpeta sobre la raíz de la copia del repositorio, sin borrar `.git` ni archivos nuevos de terceros. Resolver conflictos mediante comparación de contenido. El directorio de presentación ya tiene contenido; `.gitkeep` anterior puede conservarse o retirarse.
4. Revisar `git diff` y `git status`; comprobar el DSL en Structurizr y abrir la presentación. Los diagramas SVG y fuentes DOT ya están incluidos. Para regenerar los escenarios y tácticas usar `node generar_escenarios.js` y `node generar_tacticas.js` en sus carpetas, con Graphviz instalado.
5. Si el equipo aprueba la revisión, `git add` los archivos revisados, `git commit -m "Ajusta arquitectura VIVO al modelo de negocio real"`, `git push -u origin ajustes-negocio-vivo` y abrir PR hacia `main`. No fusionar sin aprobación.

**Nota:** no se ejecutó implementación ni pruebas RNDC; no se validó DSL con el motor de Structurizr. La validación local de enlaces, SVG y estructura se registra en `VALIDACION_DOCUMENTAL.md`.
