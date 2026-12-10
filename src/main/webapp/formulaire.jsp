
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
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Finaliser ma commande</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="assets/css/client.css?v=2">

</head>

<body>

    <jsp:include page="includes/header.jsp" />

    <main class="container">

        <div class="d-flex justify-content-center
                    align-items-center flex-wrap gap-3 mt-4">

            <span class="text-success fw-semibold">

                <i class="bi bi-check-circle-fill"></i>
                Panier

            </span>

            <i class="bi bi-chevron-right text-secondary"></i>

            <span class="text-primary fw-bold">

                <i class="bi bi-2-circle-fill"></i>
                Coordonnées

            </span>

            <i class="bi bi-chevron-right text-secondary"></i>

            <span class="text-secondary">

                <i class="bi bi-3-circle"></i>
                Confirmation

            </span>

        </div>

        <div class="page-heading">

            <h1>Finaliser ma commande</h1>

            <p>
                Renseignez vos coordonnées pour enregistrer votre commande.
            </p>

        </div>

        <div class="row g-4">

            <div class="col-lg-8">

                <div class="content-card">

                    <h5 class="fw-bold mb-4">

                        <i class="bi bi-person-circle text-primary"></i>
                        Informations personnelles

                    </h5>

                    <form action="Commander" method="POST">

                        <div class="row g-3">

                            <div class="col-md-6">

                                <label for="nom" class="form-label">
                                    Nom
                                </label>

                                <input type="text"
                                       id="nom"
                                       name="nom"
                                       class="form-control"
                                       placeholder="Votre nom"
                                       autocomplete="family-name"
                                       required>

                            </div>

                            <div class="col-md-6">

                                <label for="prenom" class="form-label">
                                    Prénom
                                </label>

                                <input type="text"
                                       id="prenom"
                                       name="prenom"
                                       class="form-control"
                                       placeholder="Votre prénom"
                                       autocomplete="given-name"
                                       required>

                            </div>

                            <div class="col-12">

                                <label for="tel" class="form-label">
                                    Téléphone
                                </label>

                                <input type="tel"
                                       id="tel"
                                       name="tel"
                                       class="form-control"
                                       placeholder="+216 XX XXX XXX"
                                       autocomplete="tel"
                                       required>

                            </div>

                            <div class="col-12">

                                <label for="adresse" class="form-label">
                                    Adresse
                                </label>

                                <textarea id="adresse"
                                          name="adresse"
                                          class="form-control"
                                          rows="4"
                                          placeholder="Votre adresse complète"
                                          autocomplete="street-address"
                                          required></textarea>

                            </div>

                        </div>

                        <button type="submit"
                                class="btn-store w-100 mt-4">

                            <i class="bi bi-check-circle"></i>
                            Enregistrer la commande

                        </button>

                    </form>

                    <a href="afficherPanier.jsp"
                       class="btn-store-outline mt-3">

                        <i class="bi bi-arrow-left"></i>
                        Retour au panier

                    </a>

                </div>

            </div>

            <div class="col-lg-4">

                <div class="content-card">

                    <h5 class="fw-bold mb-4">

                        <i class="bi bi-bag-check text-primary"></i>
                        Votre commande

                    </h5>

                    <% for (Article article : panier) { %>

                        <div class="d-flex align-items-center gap-3 mb-3">

                            <div class="small-product-icon">

                                <i class="bi bi-box-seam"></i>

                            </div>

                            <div class="flex-grow-1">

                                <div class="fw-semibold">

                                    <%= article.getNom() %>

                                </div>

                                <div class="text-secondary small">

                                    <%= String.format("%.2f", article.getPrix()) %> €

                                </div>

                            </div>

                        </div>

                    <% } %>

                    <div class="summary-line">

                        <span>Nombre d'articles</span>
                        <strong><%= panier.size() %></strong>

                    </div>

                    <div class="summary-total">

                        <span>Total</span>

                        <span>
                            <%= String.format("%.2f", total) %> €
                        </span>

                    </div>

                </div>

            </div>

        </div>

    </main>

    <jsp:include page="includes/footer.jsp" />

</body>
</html>
