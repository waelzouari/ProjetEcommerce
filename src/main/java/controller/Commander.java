package controller;

import java.io.IOException;
import java.util.Vector;

import jakarta.servlet.ServletContext;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.Article;
import model.Commande;

@WebServlet("/Commander")
public class Commander extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nom = request.getParameter("nom");
        String prenom = request.getParameter("prenom");
        String tel = request.getParameter("tel");
        String adresse = request.getParameter("adresse");

        if (nom == null || nom.isBlank()
                || prenom == null || prenom.isBlank()
                || tel == null || tel.isBlank()
                || adresse == null || adresse.isBlank()) {

            response.sendError(400, "Tous les champs sont obligatoires.");
            return;
        }

        HttpSession session = request.getSession();

        synchronized (session) {

            Vector<Article> panier =
                (Vector<Article>) session.getAttribute("panier");

            if (panier == null || panier.isEmpty()) {
                response.sendRedirect("afficherPanier.jsp");
                return;
            }

            Commande commande = new Commande(
                nom,
                prenom,
                tel,
                adresse,
                new Vector<Article>(panier)
            );

            ServletContext application = getServletContext();

            synchronized (application) {

                Vector<Commande> commandes =
                    (Vector<Commande>) application.getAttribute("commandes");

                if (commandes == null) {
                    commandes = new Vector<Commande>();
                }

                commandes.add(commande);

                application.setAttribute("commandes", commandes);
            }

            session.removeAttribute("panier");

            session.setAttribute("commandeConfirmee", true);
        }

        response.sendRedirect(
            request.getContextPath() + "/confirmation.jsp"
        );
    }
}