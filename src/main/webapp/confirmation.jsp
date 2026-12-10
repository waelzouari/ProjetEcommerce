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
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>PixelStore | Commande confirmée</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link rel="stylesheet" href="assets/css/catalogue.css">
</head>
<body class="catalogue-page">
    <jsp:include page="includes/catalogue-header.jsp" />

    <main class="catalogue-main confirmation-wrap">
        <div class="container">
            <section class="pixel-card confirmation-card">
                <div class="confirmation-success-icon"><i class="bi bi-check-lg" aria-hidden="true"></i></div>
                <h1>Commande confirmée !</h1>
                <p>Merci pour votre confiance. Votre commande a été enregistrée avec succès.</p>
                <p>Votre panier est maintenant vide.</p>
                <a href="catalogue1.jsp" class="pixel-button-primary"><i class="bi bi-shop" aria-hidden="true"></i>Retour à la boutique</a>
            </section>
        </div>
    </main>

    <jsp:include page="includes/catalogue-footer.jsp" />
</body>
</html>
