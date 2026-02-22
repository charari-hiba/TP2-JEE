<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.util.*" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Ajouter des noms</h2>

<form method="post">
    Nom : <input type="text" name="nom" required>
    <button type="submit">Ajouter</button>
</form>

<%
    List<String> noms = (List<String>) session.getAttribute("listeNoms");

    if (noms == null) {
        noms = new ArrayList<>();
    }

    String nouveauNom = request.getParameter("nom");
    if (nouveauNom != null && !nouveauNom.isEmpty()) {
        noms.add(nouveauNom);
    }

    session.setAttribute("listeNoms", noms);
%>

<h3>Liste des noms :</h3>

<ul>
    <c:forEach var="n" items="${listeNoms}">
        <li>${n}</li>
    </c:forEach>
</ul>