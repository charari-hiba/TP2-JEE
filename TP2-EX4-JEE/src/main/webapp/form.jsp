<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<h2>Test d'âge</h2>

<form method="post">
    Entrez votre âge :
    <input type="number" name="age" required>
    <button type="submit">Valider</button>
</form>

<c:if test="${not empty param.age}">
    
    <c:choose>
        <c:when test="${param.age > 18}">
            <p>Majeur</p>
        </c:when>
        <c:otherwise>
            <p>Mineur</p>
        </c:otherwise>
    </c:choose>

</c:if>