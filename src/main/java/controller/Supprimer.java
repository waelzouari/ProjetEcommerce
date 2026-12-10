
package controller;

import java.io.IOException;
import java.util.Vector;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Article;

@WebServlet("/Supprimer")
public class Supprimer extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int index = Integer.parseInt(request.getParameter("index"));

        HttpSession session = request.getSession();

        Vector<Article> panier =
                (Vector<Article>) session.getAttribute("panier");

        if (panier != null && index >= 0 && index < panier.size()) {
            panier.remove(index);
            session.setAttribute("panier", panier);
        }

        response.sendRedirect("afficherPanier.jsp");
    }
}
