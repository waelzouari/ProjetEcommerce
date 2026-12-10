
<%@ page contentType="text/html;charset=UTF-8" %>

<%
    Boolean commandeConfirmee =
        (Boolean) session.getAttribute("commandeConfirmee");

    if (!Boolean.TRUE.equals(commandeConfirmee)) {
        response.sendRedirect("catalogue1.jsp");
        return;
    }

    session.removeAttribute("commandeConfirmee");
%>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Commande confirmée</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <link rel="stylesheet" href="assets/css/client.css?v=2">

</head>

<body>

    <jsp:include page="includes/header.jsp" />

    <main class="container">

        <div class="row justify-content-center mt-5">

            <div class="col-lg-7">

                <div class="content-card text-center py-5">

                    <div class="confirmation-icon">

                        <i class="bi bi-check-lg"></i>

                    </div>

                    <h1 class="fw-bold mt-4">
                        Commande confirmée !
                    </h1>

                    <p class="text-secondary mt-3">
                        Merci pour votre confiance.
                        Votre commande a été enregistrée avec succès.
                    </p>

                    <p class="text-secondary">
                        Votre panier est maintenant vide.
                    </p>

                    <a href="catalogue1.jsp"
                       class="btn-store mt-3">

                        <i class="bi bi-shop"></i>
                        Retour à la boutique

                    </a>

                </div>

            </div>

        </div>

    </main>

    <jsp:include page="includes/footer.jsp" />

</body>
</html>
