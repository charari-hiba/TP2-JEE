<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<jsp:useBean id="p" class="beans.JavaBean" scope="request" />

<jsp:setProperty name="p" property="*" />

<h2>Saisie des informations</h2>

<form method="post">
    Nom : <input type="text" name="nom"><br>
    Prénom : <input type="text" name="prenom"><br>
    Age : <input type="number" name="age"><br>
    <button type="submit">Envoyer</button>
</form>

<c:if test="${not empty p.nom}">
    <h3>Informations saisies :</h3>
    Nom : ${p.nom} <br>
    Prénom : ${p.prenom} <br>
    Age : ${p.age}
</c:if>