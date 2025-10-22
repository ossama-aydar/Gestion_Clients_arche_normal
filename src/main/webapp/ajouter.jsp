<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Nouveau Client</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-4 card">
        <div class="bg-primary text-white p-3 rounded-top mb-4">
            <h2 class="m-0">Nouveau Client</h2>
        </div>
        <c:if test="${not empty message}">
            <div class="alert alert-success">${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <form method="post" action="${pageContext.request.contextPath}/clients/add" class="mb-3">
            <div class="mb-2">
                <label class="form-label">ID :</label>
                <input type="number" name="id" class="form-control w-100" placeholder="ID" required>
            </div>
            <div class="mb-2">
                <label class="form-label">Nom Client :</label>
                <input type="text" name="nom" class="form-control w-100" placeholder="Nom Client" required>
            </div>
            <div class="mb-2">
                <label class="form-label">Prénom Client :</label>
                <input type="text" name="prenom" class="form-control w-100" placeholder="Prénom Client" required>
            </div>
            <div class="mb-2">
                <label class="form-label">Age :</label>
                <input type="number" name="age" class="form-control w-100" min="0" placeholder="Age" required>
            </div>
            <button class="btn btn-primary btn-sm" type="submit">Ajouter</button>
            <a href="${pageContext.request.contextPath}/clients" class="btn btn-secondary btn-sm">Retour</a>
        </form>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
