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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PixelStore | Mon panier</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/catalogue.css">
</head>
<body class="catalogue-page">
    <jsp:include page="includes/catalogue-header.jsp" />

    <main class="catalogue-main">
        <section class="catalogue-hero">
            <div class="container catalogue-hero-content">
                <div>
                    <h1>Mon panier</h1>
                    <p>Retrouvez les articles que vous avez sélectionnés</p>
                    <div class="catalogue-hero-line" aria-hidden="true"></div>
                </div>
                <div class="client-hero-icon" aria-hidden="true"><i class="bi bi-cart3"></i></div>
            </div>
        </section>

        <section class="container client-content">
            <% if (panier == null || panier.isEmpty()) { %>
                <div class="pixel-card pixel-empty">
                    <div class="pixel-empty-icon"><i class="bi bi-cart-x" aria-hidden="true"></i></div>
                    <h2>Votre panier est vide</h2>
                    <p>Découvrez nos produits et commencez vos achats.</p>
                    <a href="catalogue1.jsp" class="pixel-button-primary">
                        <i class="bi bi-arrow-left" aria-hidden="true"></i>
                        Découvrir les produits
                    </a>
                </div>
            <% } else { %>
                <div class="client-grid">
                    <div class="pixel-card">
                        <div class="pixel-card-body">
                            <h2 class="pixel-card-title"><i class="bi bi-bag-check" aria-hidden="true"></i>Articles sélectionnés (<%= nombre %>)</h2>
                        </div>
                        <div class="catalogue-table-scroll">
                            <table class="cart-table">
                                <thead><tr><th>Article</th><th>Prix</th><th>Action</th></tr></thead>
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
                                            <div class="cart-product">
                                                <span class="catalogue-product-icon"><i class="bi <%= icone %>" aria-hidden="true"></i></span>
                                                <div>
                                                    <strong><%= article.getNom() %></strong>
                                                    <div class="cart-product-description"><%= description %></div>
                                                </div>
                                            </div>
                                        </td>
                                        <td class="cart-price"><%= String.format("%.2f", article.getPrix()) %> €</td>
                                        <td>
                                            <a href="Supprimer?index=<%= i %>" class="cart-remove" title="Supprimer cet article" aria-label="Supprimer cet article">
                                                <i class="bi bi-trash3" aria-hidden="true"></i>
                                            </a>
                                        </td>
                                    </tr>
                                <% } %>
                                </tbody>
                            </table>
                        </div>
                        <div class="cart-actions">
                            <a href="catalogue1.jsp" class="pixel-button-secondary">
                                <i class="bi bi-arrow-left" aria-hidden="true"></i>
                                Continuer mes achats
                            </a>
                        </div>
                    </div>

                    <aside class="pixel-card summary-card">
                        <div class="pixel-card-body">
                            <h2 class="pixel-card-title"><i class="bi bi-receipt" aria-hidden="true"></i>Récapitulatif</h2>
                            <div class="summary-row"><span>Nombre d'articles</span><strong><%= nombre %></strong></div>
                            <div class="summary-row"><span>Sous-total</span><strong><%= String.format("%.2f", total) %> €</strong></div>
                            <div class="summary-total"><span>Total</span><span><%= String.format("%.2f", total) %> €</span></div>
                            <form action="formulaire.jsp" method="GET">
                                <button type="submit" class="pixel-button-primary mt-4">Commander<i class="bi bi-arrow-right" aria-hidden="true"></i></button>
                            </form>
                        </div>
                    </aside>
                </div>
            <% } %>
        </section>
    </main>

    <jsp:include page="includes/catalogue-footer.jsp" />
</body>
</html>
