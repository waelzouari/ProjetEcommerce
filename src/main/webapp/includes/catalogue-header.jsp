<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="model.Article" %>

<%
    Vector<Article> cataloguePanier =
        (Vector<Article>) session.getAttribute("panier");

    int nombreArticlesCatalogue =
        cataloguePanier == null ? 0 : cataloguePanier.size();

    String contexteCatalogue = request.getContextPath();
    String pageCatalogue = request.getServletPath();
%>

<header class="catalogue-header">
    <nav class="catalogue-nav container" aria-label="Navigation principale">
        <a class="catalogue-logo"
           href="<%= contexteCatalogue %>/catalogue1.jsp"
           aria-label="PixelStore, accueil du catalogue">
            <img src="<%= contexteCatalogue %>/assets/images/logo-pixelstore.png"
                 alt="PixelStore"
                 width="178"
                 height="60">
        </a>

        <button class="catalogue-menu-toggle"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#catalogueNavigation"
                aria-controls="catalogueNavigation"
                aria-expanded="false"
                aria-label="Ouvrir le menu">
            <i class="bi bi-list" aria-hidden="true"></i>
        </button>

        <div class="collapse catalogue-nav-content" id="catalogueNavigation">
            <div class="catalogue-links">
                <a class="catalogue-nav-link <%= pageCatalogue.equals("/catalogue1.jsp") ? "active" : "" %>"
                   href="<%= contexteCatalogue %>/catalogue1.jsp">
                    <i class="bi bi-grid" aria-hidden="true"></i>
                    Catalogue 1
                </a>

                <a class="catalogue-nav-link <%= pageCatalogue.equals("/catalogue2.jsp") ? "active" : "" %>"
                   href="<%= contexteCatalogue %>/catalogue2.jsp">
                    <i class="bi bi-grid" aria-hidden="true"></i>
                    Catalogue 2
                </a>
            </div>

            <span class="catalogue-nav-separator" aria-hidden="true"></span>

            <div class="catalogue-actions">
                <a class="catalogue-outline-link"
                   href="<%= contexteCatalogue %>/login.jsp">
                    <i class="bi bi-person" aria-hidden="true"></i>
                    Page Admin
                </a>

                <a class="catalogue-outline-link catalogue-cart-link"
                   href="<%= contexteCatalogue %>/afficherPanier.jsp">
                    <i class="bi bi-cart3" aria-hidden="true"></i>
                    Afficher panier
                    <span class="catalogue-cart-count" aria-label="<%= nombreArticlesCatalogue %> article(s) dans le panier">
                        <%= nombreArticlesCatalogue %>
                    </span>
                </a>
            </div>
        </div>
    </nav>
</header>
