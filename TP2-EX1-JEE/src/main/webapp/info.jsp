<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.Date" %>
<!DOCTYPE html>
<html>
<head>
    <title>Informations utilisateur</title>
</head>
<body>

    <h2>Date et heure actuelles :</h2>
    <p><%= new Date() %></p>

    <%
        // Déclaration et initialisation des variables
        String nom = "Hiba";
        int age = 20;
        String adresse = "Casablanca, Maroc";
    %>

    <h2>Informations utilisateur :</h2>
    <p>Nom : <%= nom %></p>
    <p>Age : <%= age %></p>
    <p>Adresse : <%= adresse %></p>

</body>
</html>