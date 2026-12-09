// Interacción de la demostración. La presentación se define en style.css.
const formulario = document.querySelector('#ficha');
const lista = document.querySelector('#lista');
const aviso = document.querySelector('#aviso');

formulario.addEventListener('reset', () => {
  aviso.textContent = 'Borrador descartado.';
});

formulario.addEventListener('submit', (evento) => {
  evento.preventDefault();
  const datos = new FormData(formulario);
  const nombre = datos.get('nombre').trim();
  const urgencia = datos.get('urgencia');
  const tarjeta = document.createElement('article');
  tarjeta.className = 'tarjeta';
  const etiqueta = document.createElement('span');
  etiqueta.className = 'etiqueta etiqueta--' + urgencia.toLowerCase();
  etiqueta.textContent = 'Urgencia ' + urgencia.toLowerCase();
  const titulo = document.createElement('h3');
  titulo.textContent = nombre;
  const detalle = document.createElement('p');
  detalle.textContent = datos.get('especie') + ' · Reporte recibido';
  tarjeta.append(etiqueta, titulo, detalle);
  lista.prepend(tarjeta);
  formulario.reset();
  aviso.textContent = 'Ficha agregada para ' + nombre + '.';
  formulario.elements.nombre.focus();
});
