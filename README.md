# Gestor de personas en Ruby con Rails

Este es un proyecto básico desarrollado con **Ruby on Rails** que permite gestionar un listado de personas.  
Se incluyen funcionalidades de creación, listado, detalle, edición y eliminación de registros, además de validaciones y estilos personalizados.

---

## Pasos realizados

1. **Creación del proyecto Rails**  
   - Proyecto generado desde la línea de comandos con `rails new`.

2. **Scaffold para Persona**  
   - Se generó un scaffold para el modelo `Persona` con los atributos:  
     - `nombre` (string)  
     - `apellido` (string)  
     - `fecha_nacimiento` (date)  
     - `dni` (integer)  

3. **Método `edad` en el modelo**  
   - Se implementó un método de instancia que calcula la edad de cada persona en años a partir de su fecha de nacimiento.  

4. **Método `promedio_edad` en el modelo**  
   - Se agregó un método de clase que calcula el promedio de edad de todas las personas cargadas en el sistema.  

5. **Validaciones personalizadas en el modelo**  
   - Validación de `dni`: obligatorio, numérico, exactamente 8 dígitos.  
   - Validación de `nombre`: obligatorio, longitud mínima de 3 y máxima de 15 caracteres.  
   - Validación de `apellido`: obligatorio, longitud mínima de 4 y máxima de 20 caracteres.  
   - Todos los mensajes de error fueron personalizados en español.  

6. **Ordenamiento en el controlador**  
   - En el método `index` del `PersonasController`, las personas se muestran ordenadas por **mes de nacimiento** utilizando Arel/SQL.  
   - También se muestra el **promedio de edad** en la vista.  

7. **Rutas**  
   - Se definió `root "personas#index"` en `routes.rb` para que la página principal sea el listado de personas.  
   - Se agregaron las rutas RESTful con `resources :personas`.  

8. **Internacionalización (i18n)**  
   - Se agregó un archivo `es.yml` en `config/locales/` para mostrar mensajes y validaciones en español.  

9. **Estilos personalizados (CSS)**  
   - Se agregaron estilos dentro de `app/assets/stylesheets` para personalizar la apariencia de las vistas.  
   - Se aplicaron estilos específicos para:  
     - Listado de personas (cards con grid).  
     - Vista de detalle de cada persona.  
     - Formularios con diseño centrado y validaciones visibles.  
     - Botones estilizados para acciones (`Crear persona nueva`,`Detalle de la persona`,`Editar`, `Volver al listado`, `Borrar`).  

---

## Tecnologías utilizadas

- **Ruby**  
- **Ruby on Rails**  
- **PostgreSQL** (para la base de datos)  
- **ERB (Embedded Ruby)** para las vistas  
- **CSS personalizado** para estilos  

---

## Ejecución

1. Instalar dependencias:

    bash/cmd/powershell
        bundle install
2. Crear y migrar base de datos:
    bash/cmd/powershell
        rails db:create
        rails db:migrate
3. Iniciar el servidor
    bash/cmd/powershell
        rails server | rails s
4.  Abrir en el navegador
    http://localhost:3000
    
