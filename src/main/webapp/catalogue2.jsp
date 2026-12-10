
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Périphériques</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="assets/css/client.css?v=2">

</head>

<body>

    <jsp:include page="includes/header.jsp" />

    <main class="container">

        <section class="hero-section">

            <div class="row align-items-center">

                <div class="col-md-9">

                    <span class="eyebrow text-info">
                        Accessoires et équipements
                    </span>

                    <h1 class="mt-3">
                        Améliorez votre expérience.
                    </h1>

                    <p>
                        Complétez votre installation avec
                        des accessoires informatiques
                        performants et modernes.
                    </p>

                </div>

                <div class="col-md-3 text-center">
                    <i class="bi bi-display hero-icon"></i>
                </div>

            </div>

        </section>

        <div class="d-flex justify-content-between
                    align-items-center mb-4">

            <div>

                <h2 class="section-title">
                    Nos produits
                </h2>

                <p class="section-description mb-0">
                    Accessoires et périphériques informatiques.
                </p>

            </div>

            <span class="badge bg-light text-dark border p-2">
                Page 2 / 2
            </span>

        </div>

        <div class="table-responsive content-card p-3">

            <table class="table store-table mb-0">

                <thead>
                    <tr>
                        <th>Article</th>
                        <th>Description</th>
                        <th>Prix</th>
                        <th>Action</th>
                    </tr>
                </thead>

                <tbody>

                    <tr>

                        <td>
                            <div class="d-flex align-items-center gap-3">

                                <div class="small-product-icon">
                                    <i class="bi bi-keyboard"></i>
                                </div>

                                <strong>Clavier mécanique</strong>

                            </div>
                        </td>

                        <td class="text-secondary">
                            Switches Cherry MX
                        </td>

                        <td>
                            <strong>89.99 €</strong>
                        </td>

                        <td>
                            <a href="Ajouter?id=3"
                               class="btn-store">

                                <i class="bi bi-cart-plus"></i>
                                Ajouter au panier

                            </a>
                        </td>

                    </tr>

                    <tr>

                        <td>
                            <div class="d-flex align-items-center gap-3">

                                <div class="small-product-icon">
                                    <i class="bi bi-display"></i>
                                </div>

                                <strong>Écran 24"</strong>

                            </div>
                        </td>

                        <td class="text-secondary">
                            Full HD, 144Hz
                        </td>

                        <td>
                            <strong>199.99 €</strong>
                        </td>

                        <td>
                            <a href="Ajouter?id=4"
                               class="btn-store">

                                <i class="bi bi-cart-plus"></i>
                                Ajouter au panier

                            </a>
                        </td>

                    </tr>

                </tbody>

            </table>

        </div>

        <div class="d-flex justify-content-center
                    align-items-center gap-2 mt-4">

            <a href="catalogue1.jsp"
               class="btn-store-outline">

                <i class="bi bi-arrow-left"></i>
                Retour

            </a>

            <a href="catalogue1.jsp"
               class="btn-store-outline">1</a>

            <span class="btn-store">2</span>

        </div>

    </main>

    <jsp:include page="includes/footer.jsp" />

</body>
</html>
