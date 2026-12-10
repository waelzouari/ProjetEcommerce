
<%@ page contentType="text/html;charset=UTF-8" %>

<footer class="store-footer">

    <div class="container">

        <div class="row align-items-center gy-3">

            <div class="col-md-5">

                <a class="store-brand"
                   href="<%= request.getContextPath() %>/catalogue1.jsp">
                    <img src="<%= request.getContextPath() %>/assets/images/logo-pixelstore.png"
                         class="brand-logo brand-logo--footer"
                         height="34"
                         alt="PixelStore">

                </a>

                <p class="small mt-2 mb-0">
                    Votre boutique de matériel informatique.
                </p>

            </div>

            <div class="col-md-4 text-md-center">

                <span class="small">
                    Projet Web Dynamique — Java EE MVC
                </span>

            </div>

            <div class="col-md-3 text-md-end">

                <a href="<%= request.getContextPath() %>/admin.jsp"
                   class="small">

                    <i class="bi bi-shield-lock"></i>
                    Administration

                </a>

            </div>

        </div>

        <hr>

        <p class="text-center small mb-0">
            &copy; <%= java.time.Year.now().getValue() %>
            PixelStore. Tous droits réservés.
        </p>

    </div>

</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
