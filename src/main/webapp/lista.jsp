<%@ page contentType="text/html; charset=UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="org.sena.model.Empleado" %>

<!doctype html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Lista Empleados</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4">
    <h2>Empleados</h2>

    <% String msg = (String) request.getAttribute("msg"); %>
    <% if (msg != null && !msg.isBlank()) { %>
    <div class="alert alert-success"><%= msg %></div>
    <% } %>

    <table class="table table-bordered table-sm">
        <thead class="thead-light">
        <tr>
            <th>Código</th><th>Nombres</th><th>Apellidos</th>
            <th>Dirección</th><th>Teléfono</th><th>Fecha</th><th>Sangre</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Empleado> empleados = (List<Empleado>) request.getAttribute("empleados");
            if (empleados != null) {
                for (Empleado e : empleados) {
        %>
        <tr>
            <td><%= e.getCodigo() %></td>
            <td><%= e.getNombres() %></td>
            <td><%= e.getApellidos() %></td>
            <td><%= e.getDireccion() %></td>
            <td><%= e.getTelefono() %></td>
            <td><%= e.getFn() %></td>
            <td><%= e.getSangre() %></td>
        </tr>
        <%
                }
            }
        %>
        </tbody>
    </table>

    <a class="btn btn-primary" href="index.jsp">Nuevo</a>
</div>
</body>
</html>
