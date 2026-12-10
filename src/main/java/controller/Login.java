package controller;

import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/Login")
public class Login extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.sendRedirect(
            request.getContextPath() + "/login.jsp"
        );
    }

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String login = request.getParameter("login");
        String password = request.getParameter("password");

        if ("admin".equals(login) && "Admin@123".equals(password)) {

            HttpSession session = request.getSession();

            request.changeSessionId();

            session.setAttribute("adminConnecte", true);

            response.sendRedirect(
                request.getContextPath() + "/admin.jsp"
            );

        } else {

            request.setAttribute(
                "erreur",
                "Identifiant ou mot de passe incorrect."
            );

            request.getRequestDispatcher("/login.jsp")
                   .forward(request, response);
        }
    }
}