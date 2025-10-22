<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Liste des Clients</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
<div class="container py-4 card">
    <div class="bg-primary text-white p-3 rounded-top mb-4">
        <h2 class="m-0">Liste des Clients</h2>
    </div>
    <c:if test="${not empty message}">
        <div class="alert alert-success">${message}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div class="alert alert-danger">${error}</div>
    </c:if>
    <form method="get" action="${pageContext.request.contextPath}/clients" class="row align-items-center mb-3 gx-2">
        <div class="col-auto">
            <label class="fw-bold mb-1">Client :</label>
        </div>
        <div class="col-auto">
            <input type="text" name="search" class="form-control w-100" style="margin-right:16px;" placeholder="Nom ou prénom" value="${search}">
        </div>
        <div class="col-auto" style="margin-left:8px;">
            <button type="submit" class="btn btn-primary btn-sm">Chercher</button>
        </div>
        <div class="col-auto">
            <a href="${pageContext.request.contextPath}/clients/add" class="btn btn-warning btn-sm me-2">Nouveau Client</a>
        </div>
    </form>
    <table class="table table-bordered align-middle">
        <thead class="table-light">
            <tr>
                <th>id</th>
                <th>nom</th>
                <th>prenom</th>
                <th>age</th>
                <th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach var="client" items="${clients}">
                <tr>
                    <td>${client.id}</td>
                    <td>${client.nom}</td>
                    <td>${client.prenom}</td>
                    <td>${client.age}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/clients/edit?id=${client.id}" class="btn btn-success btn-sm me-2">Editer</a>
                        <form method="post" action="${pageContext.request.contextPath}/clients/delete" style="display:inline;">
                            <input type="hidden" name="id" value="${client.id}">
                            <button type="submit" class="btn btn-danger btn-sm" onclick="return confirm('Êtes-vous sûr de vouloir supprimer ce client ?')">Supprimer</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            <c:if test="${empty clients}">
                <tr>
                    <td colspan="5" class="text-center py-3">Aucun client trouvé.</td>
                </tr>
            </c:if>
        </tbody>
    </table>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
