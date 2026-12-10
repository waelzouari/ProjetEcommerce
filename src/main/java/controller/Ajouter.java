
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

@WebServlet("/Ajouter")
public class Ajouter extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int id = Integer.parseInt(request.getParameter("id"));

        Article article = null;

        switch (id) {
            case 1:
                article = new Article(1, "Ordinateur portable", 699.99);
                break;

            case 2:
                article = new Article(2, "Souris sans fil", 12.99);
                break;

            case 3:
                article = new Article(3, "Clavier mécanique", 89.99);
                break;

            case 4:
                article = new Article(4, "Écran 24\"", 199.99);
                break;
        }

        HttpSession session = request.getSession();

        Vector<Article> panier =
                (Vector<Article>) session.getAttribute("panier");

        if (panier == null) {
            panier = new Vector<Article>();
        }

        if (article != null) {
            panier.add(article);
        }

        session.setAttribute("panier", panier);

        if (id == 3 || id == 4) {
            response.sendRedirect("catalogue2.jsp");
        } else {
            response.sendRedirect("catalogue1.jsp");
        }
    }
}
