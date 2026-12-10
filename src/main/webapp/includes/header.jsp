
<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.Vector" %>
<%@ page import="model.Article" %>

<%
    Vector<Article> headerPanier =
        (Vector<Article>) session.getAttribute("panier");

    int nombreArticles =
        headerPanier == null ? 0 : headerPanier.size();

    String contexte = request.getContextPath();
    String pageActuelle = request.getServletPath();
%>

<nav class="navbar navbar-expand-md store-navbar">
    <div class="container">

        <a class="store-brand"
           href="<%= contexte %>/catalogue1.jsp">
            <img src="<%= contexte %>/assets/images/logo-pixelstore.png"
                 class="brand-logo"
                 height="38"
                 alt="PixelStore">
        </a>

        <button class="navbar-toggler"
                type="button"
                data-bs-toggle="collapse"
                data-bs-target="#storeNavigation"
                aria-label="Ouvrir le menu">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse"
             id="storeNavigation">

            <div class="navbar-nav mx-auto gap-md-4 py-3 py-md-0">

                <a class="store-nav-link
                    <%= pageActuelle.equals("/catalogue1.jsp")
                    ? "active" : "" %>"
                   href="<%= contexte %>/catalogue1.jsp">
                    Ordinateurs
                </a>

                <a class="store-nav-link
                    <%= pageActuelle.equals("/catalogue2.jsp")
                    ? "active" : "" %>"
                   href="<%= contexte %>/catalogue2.jsp">
                    Périphériques
                </a>

            </div>

            <a class="cart-link"
               href="<%= contexte %>/afficherPanier.jsp">

                <i class="bi bi-cart3"></i>

                Mon panier

                <span class="cart-count">
                    <%= nombreArticles %>
                </span>

            </a>

        </div>

    </div>
</nav>
