
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Catalogue 2</title>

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
                    <h1>Catalogue des articles</h1>
                    <p>Découvrez notre sélection de produits</p>

                    <div class="catalogue-hero-line" aria-hidden="true"></div>
                </div>

                <div class="shopping-bags" aria-hidden="true">
                    <span class="shopping-bag shopping-bag-dark"></span>
                    <span class="shopping-bag shopping-bag-light"></span>
                </div>

            </div>

        </section>

        <section class="container catalogue-content" aria-label="Produits du catalogue 2">

            <div class="catalogue-table-shell">

                <div class="catalogue-table-scroll">

                    <table class="catalogue-product-table">

                        <thead>
                            <tr>
                                <th>Article</th>
                                <th>Description</th>
                                <th>Prix</th>
                                <th>Ajouter</th>
                            </tr>
                        </thead>

                        <tbody>

                            <tr>
                                <td>
                                    <div class="catalogue-product">
                                        <span class="catalogue-product-icon">
                                            <i class="bi bi-keyboard" aria-hidden="true"></i>
                                        </span>
                                        <strong class="catalogue-product-name">
                                            Clavier mécanique
                                        </strong>
                                    </div>
                                </td>

                                <td>Switches Cherry MX</td>

                                <td class="catalogue-price">89.99 €</td>

                                <td>
                                    <a href="Ajouter?id=3" class="catalogue-add-button">
                                        <i class="bi bi-cart-plus" aria-hidden="true"></i>
                                        Ajouter au panier
                                    </a>
                                </td>
                            </tr>

                            <tr>
                                <td>
                                    <div class="catalogue-product">
                                        <span class="catalogue-product-icon">
                                            <i class="bi bi-display" aria-hidden="true"></i>
                                        </span>
                                        <strong class="catalogue-product-name">
                                            Écran 24&quot;
                                        </strong>
                                    </div>
                                </td>

                                <td>Full HD, 144Hz</td>

                                <td class="catalogue-price">199.99 €</td>

                                <td>
                                    <a href="Ajouter?id=4" class="catalogue-add-button">
                                        <i class="bi bi-cart-plus" aria-hidden="true"></i>
                                        Ajouter au panier
                                    </a>
                                </td>
                            </tr>

                        </tbody>

                    </table>

                </div>

            </div>

            <div class="catalogue-pagination">
                <a href="catalogue1.jsp" class="catalogue-page-button">
                    <i class="bi bi-arrow-left" aria-hidden="true"></i>
                    Précédent
                </a>
            </div>

        </section>

    </main>

    <jsp:include page="includes/catalogue-footer.jsp" />

</body>

</html>
