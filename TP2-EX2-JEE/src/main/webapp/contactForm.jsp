<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="beans.ContactBean" %>
<!DOCTYPE html>
<html>
<head>
    <title>Confirmation</title>
</head>
<body>

<h2>Message envoyé avec succès !</h2>

<%
    ContactBean contact = (ContactBean) request.getAttribute("contact");
%>

<p>Nom : <%= contact.getNom() %></p>
<p>Email : <%= contact.getEmail() %></p>
<p>Message : <%= contact.getMessage() %></p>

</body>
</html>