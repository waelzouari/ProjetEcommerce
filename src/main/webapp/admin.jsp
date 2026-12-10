
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="model.Commande" %>
<%@ page import="model.Article" %>

<%!
    private String escapeHtml(String valeur) {
        if (valeur == null) {
            return "";
        }

        return valeur.replace("&", "&amp;")
                     .replace("<", "&lt;")
                     .replace(">", "&gt;")
                     .replace("\"", "&quot;")
                     .replace("'", "&#39;");
    }

    private double calculerTotal(Commande commande) {
        double total = 0;

        for (Article article : commande.getAchats()) {
            total += article.getPrix();
        }

        return total;
    }
%>

<%
    if (!Boolean.TRUE.equals(session.getAttribute("adminConnecte"))) {
        response.sendRedirect("login.jsp");
        return;
    }

    Vector<Commande> commandes =
        (Vector<Commande>) application.getAttribute("commandes");

    if (commandes == null) {
        commandes = new Vector<Commande>();
    } else {
        commandes = new Vector<Commande>(commandes);
    }

    int nombreCommandes = commandes.size();
    int nombreArticles = 0;
    double totalCommandes = 0;

    for (Commande commande : commandes) {
        nombreArticles += commande.getAchats().size();
        totalCommandes += calculerTotal(commande);
    }

    Commande commandeSelectionnee = null;
    int indexSelectionne = -1;

    String parametre = request.getParameter("index");

    if (parametre != null) {
        try {
            indexSelectionne = Integer.parseInt(parametre);

            if (indexSelectionne >= 0
                    && indexSelectionne < commandes.size()) {

                commandeSelectionnee =
                    commandes.get(indexSelectionne);
            }

        } catch (NumberFormatException e) {
            indexSelectionne = -1;
        }
    }
%>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Administration</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="assets/css/admin.css?v=2">

</head>

<body>

<div class="admin-layout">

    <aside class="sidebar">

        <a href="admin.jsp" class="sidebar-brand">
            <img src="<%= request.getContextPath() %>/assets/images/logo-pixelstore.png"
                 class="brand-logo brand-logo--admin"
                 height="36"
                 alt="PixelStore">

        </a>

        <div class="sidebar-label">
            Administration
        </div>

        <a href="admin.jsp" class="sidebar-link active">

            <i class="bi bi-grid-1x2-fill"></i>
            Tableau de bord

        </a>

        <a href="#commandes" class="sidebar-link">

            <i class="bi bi-bag-check"></i>
            Commandes

        </a>

        <div class="sidebar-bottom">

            <a href="catalogue1.jsp" class="sidebar-link">

                <i class="bi bi-shop"></i>
                Retour à la boutique

            </a>

            <form action="Logout" method="POST">

                <button type="submit"
                        class="sidebar-link logout-link">

                    <i class="bi bi-box-arrow-right"></i>
                    Déconnexion

                </button>

            </form>

        </div>

    </aside>

    <main class="admin-main">

        <header class="admin-header">

            <div>

                <h1>Tableau de bord</h1>

                <p>
                    Gérez les commandes de votre boutique.
                </p>

            </div>

            <div class="admin-profile">

                <div class="profile-icon">

                    <i class="bi bi-person-fill"></i>

                </div>

                <div>

                    <div class="fw-bold">
                        Administrateur
                    </div>

                    <div class="text-secondary small">
                        Gestion des commandes
                    </div>

                </div>

            </div>

        </header>

        <div class="row g-4">

            <div class="col-md-4">

                <div class="stat-card">

                    <div class="stat-icon stat-blue">

                        <i class="bi bi-bag-check"></i>

                    </div>

                    <div class="stat-label">
                        Total des commandes
                    </div>

                    <div class="stat-value">

                        <%= nombreCommandes %>

                    </div>

                </div>

            </div>

            <div class="col-md-4">

                <div class="stat-card">

                    <div class="stat-icon stat-purple">

                        <i class="bi bi-box-seam"></i>

                    </div>

                    <div class="stat-label">
                        Articles commandés
                    </div>

                    <div class="stat-value">

                        <%= nombreArticles %>

                    </div>

                </div>

            </div>

            <div class="col-md-4">

                <div class="stat-card">

                    <div class="stat-icon stat-green">

                        <i class="bi bi-wallet2"></i>

                    </div>

                    <div class="stat-label">
                        Montant total des commandes
                    </div>

                    <div class="stat-value">

                        <%= String.format("%.2f", totalCommandes) %> €

                    </div>

                </div>

            </div>

        </div>

        <section class="admin-card" id="commandes">

            <div class="d-flex justify-content-between
                        align-items-center flex-wrap gap-3">

                <div>

                    <h2 class="admin-card-title">

                        <i class="bi bi-list-ul text-primary"></i>
                        Liste des commandes

                    </h2>

                    <p class="admin-card-description mb-0">

                        Consultez les commandes enregistrées.

                    </p>

                </div>

                <div class="search-box">

                    <i class="bi bi-search"></i>

                    <input type="text"
                           id="searchInput"
                           placeholder="Rechercher un client..."
                           aria-label="Rechercher un client">

                </div>

            </div>

            <% if (commandes.isEmpty()) { %>

                <div class="empty-state">

                    <i class="bi bi-inbox"></i>

                    <h4 class="mt-3 fw-bold text-dark">
                        Aucune commande
                    </h4>

                    <p>
                        Les nouvelles commandes apparaîtront ici.
                    </p>

                </div>

            <% } else { %>

                <div class="table-responsive">

                    <table class="table admin-table mb-0"
                           id="commandesTable">

                        <thead>

                            <tr>

                                <th>Commande</th>
                                <th>Nom</th>
                                <th>Prénom</th>
                                <th>Téléphone</th>
                                <th>Adresse</th>
                                <th>Articles</th>
                                <th>Montant</th>
                                <th>Action</th>

                            </tr>

                        </thead>

                        <tbody>

                        <%
                            for (int i = 0;
                                 i < commandes.size();
                                 i++) {

                                Commande commande =
                                    commandes.get(i);
                        %>

                            <tr>

                                <td class="order-id">

                                    #<%= String.format("%03d", i + 1) %>

                                </td>

                                <td>

                                    <div class="d-flex
                                                align-items-center gap-2">

                                        <div class="customer-avatar">

                                            <i class="bi bi-person"></i>

                                        </div>

                                        <strong>

                                            <%= escapeHtml(commande.getNom()) %>

                                        </strong>

                                    </div>

                                </td>

                                <td>

                                    <%= escapeHtml(commande.getPrenom()) %>

                                </td>

                                <td class="text-nowrap">

                                    <%= escapeHtml(commande.getTel()) %>

                                </td>

                                <td>

                                    <%= escapeHtml(commande.getAdresse()) %>

                                </td>

                                <td>

                                    <%= commande.getAchats().size() %>

                                </td>

                                <td class="fw-bold text-nowrap">

                                    <%= String.format("%.2f",
                                        calculerTotal(commande)) %> €

                                </td>

                                <td>

                                    <a href="admin.jsp?index=<%= i %>#details"
                                       class="btn-details">

                                        <i class="bi bi-eye"></i>
                                        Détails

                                    </a>

                                </td>

                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

                <div id="noResults"
                     class="empty-state"
                     style="display: none;">

                    <i class="bi bi-search"></i>

                    <h5 class="mt-3">
                        Aucun résultat trouvé
                    </h5>

                    <p>
                        Essayez une autre recherche.
                    </p>

                </div>

            <% } %>

        </section>

        <% if (commandeSelectionnee != null) { %>

            <section class="admin-card" id="details">

                <div class="d-flex justify-content-between
                            align-items-center flex-wrap gap-3 mb-4">

                    <div>

                        <h2 class="admin-card-title">

                            <i class="bi bi-receipt text-primary"></i>

                            Détails de la commande
                            #<%= String.format("%03d",
                                indexSelectionne + 1) %>

                        </h2>

                        <p class="admin-card-description mb-0">

                            Informations du client et articles commandés.

                        </p>

                    </div>

                    <a href="admin.jsp#commandes"
                       class="btn-close-details">

                        <i class="bi bi-x-lg"></i>
                        Fermer

                    </a>

                </div>

                <div class="row g-3 mb-4">

                    <div class="col-md-4">

                        <div class="detail-info">

                            <div class="detail-label">

                                <i class="bi bi-person"></i>
                                Client

                            </div>

                            <div class="detail-value">

                                <%= escapeHtml(
                                    commandeSelectionnee.getPrenom()) %>

                                <%= escapeHtml(
                                    commandeSelectionnee.getNom()) %>

                            </div>

                        </div>

                    </div>

                    <div class="col-md-4">

                        <div class="detail-info">

                            <div class="detail-label">

                                <i class="bi bi-telephone"></i>
                                Téléphone

                            </div>

                            <div class="detail-value">

                                <%= escapeHtml(
                                    commandeSelectionnee.getTel()) %>

                            </div>

                        </div>

                    </div>

                    <div class="col-md-4">

                        <div class="detail-info">

                            <div class="detail-label">

                                <i class="bi bi-geo-alt"></i>
                                Adresse

                            </div>

                            <div class="detail-value">

                                <%= escapeHtml(
                                    commandeSelectionnee.getAdresse()) %>

                            </div>

                        </div>

                    </div>

                </div>

                <h5 class="fw-bold">
                    Articles commandés
                </h5>

                <div class="table-responsive">

                    <table class="table admin-table mb-0">

                        <thead>

                            <tr>

                                <th>ID Article</th>
                                <th>Nom de l'article</th>
                                <th>Prix</th>

                            </tr>

                        </thead>

                        <tbody>

                        <%
                            for (Article article :
                                 commandeSelectionnee.getAchats()) {
                        %>

                            <tr>

                                <td class="order-id">

                                    #<%= article.getId() %>

                                </td>

                                <td>

                                    <i class="bi bi-box-seam
                                              text-primary me-2"></i>

                                    <%= escapeHtml(article.getNom()) %>

                                </td>

                                <td class="fw-bold">

                                    <%= String.format("%.2f",
                                        article.getPrix()) %> €

                                </td>

                            </tr>

                        <% } %>

                        </tbody>

                    </table>

                </div>

                <div class="detail-total">

                    <span>Montant total</span>

                    <span>

                        <%= String.format("%.2f",
                            calculerTotal(commandeSelectionnee)) %> €

                    </span>

                </div>

            </section>

        <% } %>

        <footer class="admin-footer">

            &copy; <%= java.time.Year.now().getValue() %>
            PixelStore — Administration | Java EE MVC

        </footer>

    </main>

</div>

<script>

    const searchInput = document.getElementById("searchInput");
    const table = document.getElementById("commandesTable");
    const noResults = document.getElementById("noResults");

    if (table) {

        searchInput.addEventListener("input", function () {

            const recherche = this.value.toLowerCase().trim();

            const lignes = table.querySelectorAll("tbody tr");

            let nombreResultats = 0;

            lignes.forEach(function (ligne) {

                const texte = ligne.textContent.toLowerCase();

                const visible = texte.includes(recherche);

                ligne.style.display = visible ? "" : "none";

                if (visible) {
                    nombreResultats++;
                }

            });

            noResults.style.display =
                nombreResultats === 0 ? "block" : "none";

        });

    }

</script>

</body>

</html>
