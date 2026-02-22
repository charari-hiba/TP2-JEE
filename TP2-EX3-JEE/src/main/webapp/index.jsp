<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<%
    String nom = "Hiba";
    request.setAttribute("nom", nom);
%>

<h2>Afficher une variable avec JSTL</h2>

Nom : <c:out value="${nom}" />