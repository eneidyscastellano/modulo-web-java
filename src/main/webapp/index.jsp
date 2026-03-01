<%@ page contentType="text/html; charset=UTF-8" %>
<!doctype html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Formulario Empleados</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@4.5.3/dist/css/bootstrap.min.css">
</head>
<body>
<div class="container mt-4" style="max-width:520px;">
    <h1>Formulario Empleados</h1>

    <form action="EmpleadoServlet" method="post" class="form-group">
        <label><b>Código:</b></label>
        <input class="form-control" name="txt_codigo" placeholder="Código: E001" required>

        <label class="mt-2"><b>Nombres:</b></label>
        <input class="form-control" name="txt_nombres" placeholder="Ejemplo: 1erNombre 2doNombre" required>

        <label class="mt-2"><b>Apellidos:</b></label>
        <input class="form-control" name="txt_apellidos" placeholder="Ejemplo: 1erApellido 2doApellido" required>

        <label class="mt-2"><b>Dirección:</b></label>
        <input class="form-control" name="txt_direccion" placeholder="Ejemplo: # Casa Barrio Ciudad" required>

        <label class="mt-2"><b>Teléfono:</b></label>
        <input type="number" class="form-control" name="txt_telefono" placeholder="Ejemplo: 61*** o 3***" required>

        <label class="mt-2"><b>Fecha Nacimiento:</b></label>
        <input type="date" class="form-control" name="txt_fn" required>

        <label class="mt-2"><b>Tipo de Sangre:</b></label>
        <select class="form-control" name="drop_sangre" required>
            <option value="O+">O+</option><option value="O-">O-</option>
            <option value="A+">A+</option><option value="A-">A-</option>
            <option value="B+">B+</option><option value="B-">B-</option>
            <option value="AB+">AB+</option><option value="AB-">AB-</option>
        </select>

        <button class="btn btn-primary mt-3">Agregar</button>
    </form>

    <a href="EmpleadoServlet?action=list">Ver lista (GET)</a>
</div>
</body>
</html>
