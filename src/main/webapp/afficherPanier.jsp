
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="model.Article" %>

<%
    Vector<Article> panier =
        (Vector<Article>) session.getAttribute("panier");

    int nombre = panier == null ? 0 : panier.size();

    double total = 0;

    if (panier != null) {
        for (Article article : panier) {
            total += article.getPrix();
        }
    }
%>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Mon panier</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="assets/css/client.css?v=2">

</head>

<body>

    <jsp:include page="includes/header.jsp" />

    <main class="container">

        <div class="page-heading">

            <h1>
                <i class="bi bi-cart3 text-primary"></i>
                Mon panier
            </h1>

            <p>
                Retrouvez tous les articles que vous avez sélectionnés.
            </p>

        </div>

        <% if (panier == null || panier.isEmpty()) { %>

            <div class="content-card empty-state">

                <i class="bi bi-cart-x"></i>

                <h2 class="mt-4 fw-bold">
                    Votre panier est vide
                </h2>

                <p class="text-secondary">
                    Découvrez nos produits et commencez vos achats.
                </p>

                <a href="catalogue1.jsp" class="btn-store mt-3">

                    <i class="bi bi-arrow-left"></i>
                    Découvrir les produits

                </a>

            </div>

        <% } else { %>

            <div class="row g-4">

                <div class="col-lg-8">

                    <div class="content-card">

                        <h5 class="fw-bold mb-4">
                            Articles sélectionnés (<%= nombre %>)
                        </h5>

                        <div class="table-responsive">

                            <table class="table store-table mb-0">

                                <thead>

                                    <tr>
                                        <th>Article</th>
                                        <th>Prix</th>
                                        <th>Action</th>
                                    </tr>

                                </thead>

                                <tbody>

                                <%
                                    for (int i = 0; i < panier.size(); i++) {

                                        Article article = panier.get(i);

                                        String description = "";
                                        String icone = "bi-box";

                                        switch (article.getId()) {

                                            case 1:
                                                description = "HP 15 pouces, 8GB RAM";
                                                icone = "bi-laptop";
                                                break;

                                            case 2:
                                                description = "Logitech M185";
                                                icone = "bi-mouse";
                                                break;

                                            case 3:
                                                description = "Switches Cherry MX";
                                                icone = "bi-keyboard";
                                                break;

                                            case 4:
                                                description = "Full HD, 144Hz";
                                                icone = "bi-display";
                                                break;
                                        }
                                %>

                                    <tr>

                                        <td>

                                            <div class="d-flex align-items-center gap-3">

                                                <div class="small-product-icon">

                                                    <i class="bi <%= icone %>"></i>

                                                </div>

                                                <div>

                                                    <strong>
                                                        <%= article.getNom() %>
                                                    </strong>

                                                    <div class="text-secondary small mt-1">
                                                        <%= description %>
                                                    </div>

                                                </div>

                                            </div>

                                        </td>

                                        <td class="fw-bold text-nowrap">

                                            <%= String.format("%.2f", article.getPrix()) %> €

                                        </td>

                                        <td>

                                            <a href="Supprimer?index=<%= i %>"
                                               class="btn-remove"
                                               title="Supprimer cet article"
                                               aria-label="Supprimer cet article">

                                                <i class="bi bi-trash3"></i>

                                            </a>

                                        </td>

                                    </tr>

                                <% } %>

                                </tbody>

                            </table>

                        </div>

                        <a href="catalogue1.jsp"
                           class="btn-store-outline mt-4">

                            <i class="bi bi-arrow-left"></i>
                            Continuer mes achats

                        </a>

                    </div>

                </div>

                <div class="col-lg-4">

                    <div class="content-card">

                        <h5 class="fw-bold mb-3">
                            Récapitulatif
                        </h5>

                        <div class="summary-line">

                            <span>Nombre d'articles</span>
                            <strong><%= nombre %></strong>

                        </div>

                        <div class="summary-line">

                            <span>Sous-total</span>

                            <strong>
                                <%= String.format("%.2f", total) %> €
                            </strong>

                        </div>

                        <div class="summary-total">

                            <span>Total</span>

                            <span>
                                <%= String.format("%.2f", total) %> €
                            </span>

                        </div>

                        <form action="formulaire.jsp" method="GET">

                            <button type="submit"
                                    class="btn-store w-100 mt-4">

                                Commander
                                <i class="bi bi-arrow-right"></i>

                            </button>

                        </form>

                    </div>

                </div>

            </div>

        <% } %>

    </main>

    <jsp:include page="includes/footer.jsp" />

</body>
</html>
