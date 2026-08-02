# Miarca · tienda natural de productos

Tienda responsiva con slider de promociones, catálogo por categorías, tarjetas animadas, fichas verticales tipo TikTok, carrito con stock, pedido directo por WhatsApp, pedidos/ganancias, analítica y administración privada.

## Inicio rápido

1. Instala Node.js 22 o superior.
2. Abre una terminal dentro de esta carpeta.
3. Ejecuta `npm install`.
4. Ejecuta `npm run dev`.
5. Abre la dirección que aparece en la terminal.

## Acceso inicial del propietario

- Ruta: `/admin`
- Usuario: `propietario`
- Contraseña temporal: `Miarca!2026#SoloYo99`

La contraseña temporal tiene exactamente 20 caracteres y debe cambiarse en el primer acceso. La nueva contraseña requiere 20 caracteres o más, mayúscula, minúscula, número y símbolo.

En producción, configura `ADMIN_BOOTSTRAP_PASSWORD` como secreto del servidor antes del primer ingreso. No guardes la contraseña definitiva en el código.

## Qué administra el propietario

- Marca, logo, frase, ubicación, moneda y WhatsApp.
- Tema oscuro o claro y colores principales.
- Banners del slider: imagen, texto, orden, visibilidad, botón y destino.
- Categorías genéricas para poder agregar otros tipos de productos en el futuro.
- Productos con código público como `PROD-001`, nombre, categoría, precio, costo, descuento y stock.
- Características libres de cada producto.
- Cantidad adaptable de imágenes y videos mediante URL o carga de archivo por partes, sin compresión y hasta 2 GB.
- Orden de la galería e inicio y fin de cada video; la reproducción pública siempre está silenciada.
- Pedidos creados desde el carrito, con edición de líneas, cantidad y precio; estados pendiente, completado o cancelado.
- Ventas y ganancias por día, semana, mes o rango personalizado, además de exportación compatible con Excel.
- Visitantes totales, personas activas, vistas, carritos, pedidos y tiempo de interés por producto.

## Compra del cliente

El cliente agrega productos y modifica cantidades sin superar el stock. El botón **Completar en WhatsApp** registra el pedido en el panel y abre directamente un mensaje con número de pedido, códigos, nombres, categorías, cantidades, subtotales y total. No solicita nombre, teléfono, dirección ni formulario.

En celular, cada producto ocupa una pantalla completa con desplazamiento vertical y ajuste tipo TikTok. Al abrir una URL como `/productos/prod-003`, ese código siempre aparece primero y luego continúa el resto del catálogo.

## Datos y seguridad

Los productos, categorías, banners, credenciales, pedidos, ganancias, analítica y configuración se guardan en `DB`. Las imágenes y videos cargados se guardan en `BUCKET`.

- Solo existe el usuario propietario; no hay registro público.
- PBKDF2-SHA-256 con sal única y 180 000 iteraciones.
- Sesiones opacas del servidor y cookies HttpOnly, Secure en producción y SameSite Strict.
- Cambio obligatorio de la contraseña temporal.
- Confirmación antes de guardar, eliminar o cerrar sesión.
- Archivos pequeños por carga directa y archivos grandes por partes de 8 MB, evitando respuestas `Payload Too Large`.

Antes de publicar, reemplaza el número de WhatsApp y los recursos demostrativos desde el panel.
