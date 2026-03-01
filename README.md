# Modulo Web Java

Aplicación web Java (Servlet + JSP) para registrar empleados en memoria y listar los registros.

## Funcionalidad
- Formulario de creación de empleado en `index.jsp`.
- Guarda datos en una lista en memoria (`EmpleadoServlet`), sin base de datos.
- Muestra el listado en `lista.jsp`.
- Flujo principal:
  - `POST /EmpleadoServlet` guarda empleado.
  - `GET /EmpleadoServlet?action=list` muestra la lista.

## Estructura principal
- `src/main/java/org/sena/model/Empleado.java`: modelo de datos.
- `src/main/java/org/sena/controller/EmpleadoServlet.java`: lógica HTTP.
- `src/main/webapp/index.jsp`: formulario.
- `src/main/webapp/lista.jsp`: tabla de empleados.

## Requisitos
- Java 17
- Maven 3.x
- Apache Tomcat 10.1+

## Cómo levantar el proyecto
1. Compilar y generar WAR:
```bash
mvn clean package
```

2. Desplegar en Tomcat:
```bash
sudo cp target/modulo-web-java-1.0.0.war /usr/share/tomcat/webapps/modulo-web-java.war
sudo systemctl restart tomcat
```

3. Abrir en navegador:
- `http://localhost:8080/modulo-web-java/index.jsp`

## Notas
- Los datos se pierden al reiniciar Tomcat (almacenamiento en memoria).
- Si cambias JSP/Servlet y no refleja cambios, recompila (`mvn clean package`) y vuelve a copiar el WAR.
