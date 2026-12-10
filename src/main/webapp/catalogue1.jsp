
<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Ordinateurs</title>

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
                        Bienvenue chez PixelStore
                    </span>

                    <h1 class="mt-3">
                        La technologie à votre portée.
                    </h1>

                    <p>
                        Découvrez notre sélection de matériel
                        informatique pour travailler, étudier
                        et améliorer votre quotidien.
                    </p>

                </div>

                <div class="col-md-3 text-center">
                    <i class="bi bi-laptop hero-icon"></i>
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
                    Découvrez notre sélection informatique.
                </p>

            </div>

            <span class="badge bg-light text-dark border p-2">
                Page 1 / 2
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
                                    <i class="bi bi-laptop"></i>
                                </div>

                                <strong>Ordinateur portable</strong>

                            </div>
                        </td>

                        <td class="text-secondary">
                            HP 15 pouces, 8GB RAM
                        </td>

                        <td>
                            <strong>699.99 €</strong>
                        </td>

                        <td>
                            <a href="Ajouter?id=1"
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
                                    <i class="bi bi-mouse"></i>
                                </div>

                                <strong>Souris sans fil</strong>

                            </div>
                        </td>

                        <td class="text-secondary">
                            Logitech M185
                        </td>

                        <td>
                            <strong>12.99 €</strong>
                        </td>

                        <td>
                            <a href="Ajouter?id=2"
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

            <span class="btn-store">1</span>

            <a href="catalogue2.jsp"
               class="btn-store-outline">2</a>

            <a href="catalogue2.jsp"
               class="btn-store-outline">

                Suivant
                <i class="bi bi-arrow-right"></i>

            </a>

        </div>

    </main>

    <jsp:include page="includes/footer.jsp" />

</body>
</html>
