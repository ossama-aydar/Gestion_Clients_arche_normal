<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Mettre à jour les informations du client</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container py-4 card">
        <div class="bg-primary text-white p-3 rounded-top mb-0">
            <h2 class="h5 m-0">Mettre à jour les informations du client</h2>
        </div>
        <c:if test="${not empty message}">
            <div class="alert alert-success">${message}</div>
        </c:if>
        <c:if test="${not empty error}">
            <div class="alert alert-danger">${error}</div>
        </c:if>
        <form method="post" action="${pageContext.request.contextPath}/clients/edit" class="card p-4">
            <input type="hidden" name="id" value="${client.id}">
            <div class="mb-3">
                <label class="form-label">ID :</label>
                <input type="number" name="id" class="form-control w-100" required value="${client.id}" readonly>
            </div>
            <div class="mb-3">
                <label class="form-label">Nom Client :</label>
                <input type="text" name="nom" class="form-control w-100" required value="${client.nom}">
            </div>
            <div class="mb-3">
                <label class="form-label">Prénom Client :</label>
                <input type="text" name="prenom" class="form-control w-100" required value="${client.prenom}">
            </div>
            <div class="mb-3">
                <label class="form-label">Age :</label>
                <input type="number" name="age" class="form-control w-100" min="0" required value="${client.age}">
            </div>
            <div class="d-flex justify-content-end">
                <button class="btn btn-primary btn-sm" type="submit">Modifier</button>
                <a href="${pageContext.request.contextPath}/clients" class="btn btn-secondary btn-sm ms-2">Retour</a>
            </div>
        </form>
    </div>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
