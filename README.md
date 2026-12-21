# 🏠 Bienes Raíces

Aplicación inmobiliaria full stack con un catálogo público y un panel de administración. Los visitantes pueden consultar los detalles de una propiedad y enviar una consulta vinculada a ese anuncio.

**[Visitar la aplicación](https://bienes-raices-demo-two.vercel.app/)** · [Explorar propiedades](https://bienes-raices-demo-two.vercel.app/anuncios) · [Leer el blog](https://bienes-raices-demo-two.vercel.app/blog)

## Recorrido por la demo

1. Abre **Anuncios** y elige una propiedad del catálogo.
2. Consulta la fotografía, el precio, la descripción y la cantidad de habitaciones, baños y espacios de cochera.
3. Abre el formulario de contacto desde la ficha. El formulario identifica la propiedad que te interesa.

## Panel de administración

El acceso al panel requiere iniciar sesión como administrador. Desde allí se pueden gestionar tres áreas.

| Sección | Funciones |
| --- | --- |
| Propiedades | Crear, editar y eliminar anuncios con fotografías y características del inmueble. |
| Blog | Publicar, actualizar y eliminar artículos. |
| Mensajes | Consultar solicitudes de contacto y actualizar su estado. |

## Arquitectura y tecnologías

| Componente | Implementación |
| --- | --- |
| Interfaz | React, TypeScript, Tailwind CSS y React Router. Vite genera la versión de producción. |
| API | PHP 8.4 con Apache. El cliente recibe las respuestas en JSON. |
| Datos | MariaDB en el contenedor de la demo, con acceso desde PHP mediante PDO MySQL. |
| Despliegue | Vercel sirve la interfaz y dirige las solicitudes de `/api` y `/uploads` al backend en Render, empaquetado con Docker. |

## Explorar el código

- [Rutas de React](src/router.tsx) y [vistas de la aplicación](src/views)
- [Cliente de la API en TypeScript](src/lib/api.ts) y [endpoints en PHP](backend/api)
- [Esquema de la base de datos](database/bienes_raices.sql)
- [Configuración de Vercel](vercel.json) y [contenedor del backend](backend/Dockerfile)

## Aprendizajes

En este proyecto aprendí a conectar componentes de React con una API en PHP, a reutilizar los datos de una propiedad en el formulario de contacto y a coordinar el despliegue de la interfaz y el servidor en dos plataformas.

---

**Iván Solís Vargas** · [GitHub](https://github.com/iJs09-Dev) · [LinkedIn](https://www.linkedin.com/in/ivan-solis-vargas/)
