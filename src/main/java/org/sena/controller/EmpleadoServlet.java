package org.sena.controller;


import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import org.sena.model.Empleado;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/EmpleadoServlet")
public class EmpleadoServlet extends HttpServlet {

    private static final List<Empleado> DB = new ArrayList<>();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        String codigo = req.getParameter("txt_codigo");
        String nombres = req.getParameter("txt_nombres");
        String apellidos = req.getParameter("txt_apellidos");
        String direccion = req.getParameter("txt_direccion");
        String telefono = req.getParameter("txt_telefono");
        String fn = req.getParameter("txt_fn");
        String sangre = req.getParameter("drop_sangre");

        DB.add(new Empleado(codigo, nombres, apellidos, direccion, telefono, fn, sangre));

        resp.sendRedirect(req.getContextPath() + "/EmpleadoServlet?action=list&msg=Empleado agregado");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String action = req.getParameter("action");
        if (action == null) action = "list";

        if ("list".equals(action)) {
            req.setAttribute("empleados", DB);
            req.setAttribute("msg", req.getParameter("msg"));
            req.getRequestDispatcher("/lista.jsp").forward(req, resp);
        } else {
            resp.sendRedirect(req.getContextPath() + "/index.jsp");
        }
    }
}