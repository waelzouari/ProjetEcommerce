<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="model.Article" %>

<%
    Vector<Article> panier =
        (Vector<Article>) session.getAttribute("panier");

    if (panier == null || panier.isEmpty()) {
        response.sendRedirect("afficherPanier.jsp");
        return;
    }

    double total = 0;

    for (Article article : panier) {
        total += article.getPrix();
    }
%>

<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PixelStore | Finaliser ma commande</title>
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
                    <h1>Finaliser ma commande</h1>
                    <p>Veuillez renseigner vos informations pour valider votre commande</p>
                    <div class="catalogue-hero-line" aria-hidden="true"></div>
                </div>
                <div class="client-hero-icon" aria-hidden="true"><i class="bi bi-bag-check"></i></div>
            </div>
        </section>

        <section class="container client-content">
            <div class="checkout-steps" aria-label="Étapes de la commande">
                <span class="checkout-step done"><i class="bi bi-check-circle-fill" aria-hidden="true"></i>Panier</span>
                <i class="bi bi-chevron-right" aria-hidden="true"></i>
                <span class="checkout-step active"><i class="bi bi-2-circle-fill" aria-hidden="true"></i>Coordonnées</span>
                <i class="bi bi-chevron-right" aria-hidden="true"></i>
                <span class="checkout-step"><i class="bi bi-3-circle" aria-hidden="true"></i>Confirmation</span>
            </div>

            <div class="client-grid">
                <div class="pixel-card">
                    <div class="pixel-card-body">
                        <h2 class="pixel-card-title"><i class="bi bi-person-circle" aria-hidden="true"></i>Informations personnelles</h2>
                        <form action="Commander" method="POST" class="checkout-form">
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <label for="nom" class="form-label">Nom</label>
                                    <input type="text" id="nom" name="nom" class="form-control" placeholder="Votre nom" autocomplete="family-name" required>
                                </div>
                                <div class="col-md-6">
                                    <label for="prenom" class="form-label">Prénom</label>
                                    <input type="text" id="prenom" name="prenom" class="form-control" placeholder="Votre prénom" autocomplete="given-name" required>
                                </div>
                                <div class="col-12">
                                    <label for="tel" class="form-label">Téléphone</label>
                                    <input type="tel" id="tel" name="tel" class="form-control" placeholder="+216 XX XXX XXX" autocomplete="tel" required>
                                </div>
                                <div class="col-12">
                                    <label for="adresse" class="form-label">Adresse</label>
                                    <textarea id="adresse" name="adresse" class="form-control" rows="4" placeholder="Votre adresse complète" autocomplete="street-address" required></textarea>
                                </div>
                            </div>
                            <button type="submit" class="pixel-button-primary mt-4"><i class="bi bi-check-circle" aria-hidden="true"></i>Enregistrer la commande</button>
                        </form>
                        <a href="afficherPanier.jsp" class="pixel-button-secondary mt-3"><i class="bi bi-arrow-left" aria-hidden="true"></i>Retour au panier</a>
                    </div>
                </div>

                <aside class="pixel-card summary-card">
                    <div class="pixel-card-body">
                        <h2 class="pixel-card-title"><i class="bi bi-bag-check" aria-hidden="true"></i>Votre commande</h2>
                        <% for (Article article : panier) { %>
                            <div class="order-item">
                                <span class="catalogue-product-icon"><i class="bi bi-box-seam" aria-hidden="true"></i></span>
                                <div>
                                    <div class="order-item-name"><%= article.getNom() %></div>
                                    <div class="order-item-price"><%= String.format("%.2f", article.getPrix()) %> €</div>
                                </div>
                            </div>
                        <% } %>
                        <div class="summary-row mt-3"><span>Nombre d'articles</span><strong><%= panier.size() %></strong></div>
                        <div class="summary-total"><span>Total</span><span><%= String.format("%.2f", total) %> €</span></div>
                    </div>
                </aside>
            </div>
        </section>
    </main>

    <jsp:include page="includes/catalogue-footer.jsp" />
</body>
</html>
