# Huella | Rescates y adopciones
Biblioteca universitaria de componentes de interfaz para el seguimiento de casos animales.

## Ejecutar
Extraiga la carpeta completa y abra index.html en un navegador moderno. Los archivos funcionan sin conexión. Los tres casos iniciales son ficticios. El botón Agregar ficha incorpora una tarjeta temporal, Ver fichas desplaza el foco al listado y Descartar borrador restablece los controles. Al recargar se recupera el conjunto inicial.

## Reutilizar
Enlace style.css desde la cabecera del documento. Ajuste las propiedades personalizadas de :root para cambiar la identidad de todas las pantallas. Conserve el significado de los colores.

| Elemento | Clases | Uso |
|---|---|---|
| Acción | btn + btn--primario, btn--secundario o btn--peligro | Use button para ejecutar una acción y a con href para navegar. |
| Campo | campo | Asocie cada input o select con un label mediante for e id. |
| Ficha | tarjeta dentro de rejilla | En un article, coloque la etiqueta, el nombre como encabezado y el detalle en un párrafo. |
| Urgencia | etiqueta + etiqueta--alta, etiqueta--media o etiqueta--baja | Incluya siempre el nivel en el texto visible. |

Ejemplo de una insignia:
```html
<span class="etiqueta etiqueta--alta">Urgencia alta</span>
```

## Comprobar
Recorra el formulario con Tab y active los botones con el teclado. Intente agregar un nombre vacío y después uno válido. Cambie la anchura a 360 px y compruebe que los campos se apilan. Descartar borrador conserva las fichas existentes. demo.js añade interacción local; la biblioteca visual reside íntegramente en style.css.

## Historial
El proyecto se desarrolla en feature/ui-kit y se integra en develop con un commit de fusión. El archivo historial.bundle del paquete permite recuperar las ramas y sus commits.
