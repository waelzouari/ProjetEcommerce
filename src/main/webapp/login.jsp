<%@ page contentType="text/html;charset=UTF-8" %>

<%
    if (Boolean.TRUE.equals(session.getAttribute("adminConnecte"))) {
        response.sendRedirect(request.getContextPath() + "/admin.jsp");
        return;
    }

    String erreur = (String) request.getAttribute("erreur");
%>

<!DOCTYPE html>
<html lang="fr">

<head>

    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>PixelStore | Connexion administrateur</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/assets/css/login.css?v=2">

</head>

<body>

    <main class="login-page">

        <div class="login-wrapper">

            <div class="login-brand">
                <img src="<%= request.getContextPath() %>/assets/images/logo-pixelstore.png"
                     class="brand-logo brand-logo--login"
                     height="58"
                     alt="PixelStore">
            </div>

            <div class="login-card">

                <div class="login-icon">
                    <i class="bi bi-shield-lock"></i>
                </div>

                <h1 class="login-title">
                    Espace administrateur
                </h1>

                <p class="login-description">
                    Connectez-vous pour accéder au tableau
                    de bord de votre boutique.
                </p>

                <% if (erreur != null) { %>

                    <div class="alert alert-danger" role="alert">

                        <i class="bi bi-exclamation-circle-fill"></i>

                        <strong>Connexion échouée !</strong>

                        <br>

                        Identifiant ou mot de passe incorrect.
                        Veuillez réessayer.

                    </div>

                <% } %>

                <form action="<%= request.getContextPath() %>/Login"
                      method="POST">

                    <div class="mb-4">

                        <label for="login" class="form-label">
                            Identifiant
                        </label>

                        <div class="input-wrapper">

                            <i class="bi bi-person"></i>

                            <input type="text"
                                   id="login"
                                   name="login"
                                   class="form-control <%= erreur != null ? "border-danger" : "" %>"
                                   placeholder="Votre identifiant"
                                   autocomplete="username"
                                   required>

                        </div>

                    </div>

                    <div class="mb-4">

                        <label for="password" class="form-label">
                            Mot de passe
                        </label>

                        <div class="input-wrapper">

                            <i class="bi bi-lock"></i>

                            <input type="password"
                                   id="password"
                                   name="password"
                                   class="form-control <%= erreur != null ? "border-danger" : "" %>"
                                   placeholder="Votre mot de passe"
                                   autocomplete="current-password"
                                   required>

                            <button type="button"
                                    class="toggle-password"
                                    onclick="togglePassword()"
                                    aria-label="Afficher ou masquer le mot de passe">

                                <i class="bi bi-eye"
                                   id="passwordIcon"></i>

                            </button>

                        </div>

                    </div>

                    <button type="submit" class="btn-login">

                        Se connecter

                        <i class="bi bi-arrow-right ms-2"></i>

                    </button>

                </form>

                <a href="<%= request.getContextPath() %>/catalogue1.jsp"
                   class="back-link">

                    <i class="bi bi-arrow-left"></i>
                    Retour à la boutique

                </a>

            </div>

            <div class="login-footer">

                &copy; <%= java.time.Year.now().getValue() %>
                PixelStore — Administration

            </div>

        </div>

    </main>

    <script>

        function togglePassword() {

            const password = document.getElementById("password");
            const icon = document.getElementById("passwordIcon");

            if (password.type === "password") {

                password.type = "text";
                icon.className = "bi bi-eye-slash";

            } else {

                password.type = "password";
                icon.className = "bi bi-eye";

            }
        }

    </script>

</body>

</html>
