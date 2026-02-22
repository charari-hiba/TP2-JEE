<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Gestion des Produits</h2>

<!-- Gestion des erreurs -->
<c:catch var="erreurCatch">

    <c:if test="${not empty erreur}">
        <p style="color:red">${erreur}</p>
    </c:if>

</c:catch>

<!-- Formulaire ajout -->
<h3>Ajouter un produit</h3>

<form method="post" action="gestionProduits">
    <input type="hidden" name="action" value="ajouter">

    ID : <input type="number" name="idProduit" required><br>
    Nom : <input type="text" name="nomProduit" required><br>
    Prix : <input type="number" step="0.01" name="prixProduit" required><br>

    <button type="submit">Ajouter</button>
</form>

<hr>

<!-- Liste des produits -->
<h3>Liste des produits</h3>

<table border="1">
<tr>
    <th>ID</th>
    <th>Nom</th>
    <th>Prix</th>
    <th>Action</th>
</tr>

<c:forEach var="p" items="${produits}">
<tr>
    <td>${p.idProduit}</td>
    <td>${p.nomProduit}</td>
    <td>${p.prixProduit}</td>
    <td>
        <form method="post" action="gestionProduits">
            <input type="hidden" name="action" value="supprimer">
            <input type="hidden" name="idProduit" value="${p.idProduit}">
            <button type="submit">Supprimer</button>
        </form>
    </td>
</tr>
</c:forEach>

</table>