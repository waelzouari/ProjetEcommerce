<%@ page contentType="text/html;charset=UTF-8" %>

<footer class="catalogue-footer">
    <div class="container">
        <div class="catalogue-footer-grid">
            <section class="catalogue-footer-brand" aria-labelledby="footer-brand-title">
                <h2 id="footer-brand-title" class="visually-hidden">PixelStore</h2>
                <img src="<%= request.getContextPath() %>/assets/images/logo-pixelstore.png"
                     alt="PixelStore"
                     width="174"
                     height="58">
                <p>Votre boutique en ligne de produits électroniques.</p>
            </section>

            <section aria-labelledby="footer-links-title">
                <h2 id="footer-links-title">Liens utiles</h2>
                <ul>
                    <li><a href="<%= request.getContextPath() %>/catalogue1.jsp">Catalogue 1</a></li>
                    <li><a href="<%= request.getContextPath() %>/catalogue2.jsp">Catalogue 2</a></li>
                    <li><a href="<%= request.getContextPath() %>/login.jsp">Page Admin</a></li>
                </ul>
            </section>

            <section aria-labelledby="footer-contact-title">
                <h2 id="footer-contact-title">Contact</h2>
                <p class="catalogue-contact-item">
                    <i class="bi bi-envelope" aria-hidden="true"></i>
                    Email non renseigné
                </p>
                <p class="catalogue-contact-item">
                    <i class="bi bi-telephone" aria-hidden="true"></i>
                    Téléphone non renseigné
                </p>
            </section>

            <section aria-labelledby="footer-social-title">
                <h2 id="footer-social-title">Suivez-nous</h2>
                <div class="catalogue-socials" aria-label="Réseaux sociaux non configurés">
                    <span title="Facebook — lien non configuré"><i class="bi bi-facebook" aria-hidden="true"></i></span>
                    <span title="Instagram — lien non configuré"><i class="bi bi-instagram" aria-hidden="true"></i></span>
                    <span title="YouTube — lien non configuré"><i class="bi bi-youtube" aria-hidden="true"></i></span>
                </div>
            </section>
        </div>

        <div class="catalogue-footer-bottom">
            &copy; 2026 PixelStore. Tous droits réservés.
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
