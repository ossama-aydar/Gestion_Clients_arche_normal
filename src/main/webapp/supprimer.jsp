<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Supprimer un client</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4 card">
    <div class="bg-primary text-white p-3 rounded-top mb-4">
        <h2>Supprimer le client</h2>
    </div>
    <c:if test="${not empty message}">
        <div class="alert alert-success">${message}</div>
        <a href="${pageContext.request.contextPath}/clients" class="btn btn-secondary mt-3">Retour à la liste</a>
    </c:if>
    <c:if test="${empty message}">
        <div class="alert alert-warning">Cette page n'est plus utilisée. La suppression se fait directement depuis la liste.</div>
        <a href="${pageContext.request.contextPath}/clients" class="btn btn-secondary mt-3">Retour à la liste</a>
    </c:if>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
