<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>All Groceries - FreshBasket</title>
    <link rel="stylesheet" type="text/css" href="../css/style.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="container">
    <h2>All Grocery Items</h2>

    <!-- Grocery cards -->
    <div class="grocery-grid">
        <c:forEach var="grocery" items="${groceryList}">
            <div class="grocery-card">
                <img src="../images/${grocery.imageUrl}" alt="${grocery.name}">
                <h3>${grocery.name}</h3>
                <p>Category: ${grocery.category}</p>
                <p>Net Weight: ${grocery.netWeight}</p>
                <p class="price">₹${grocery.price}</p>
                
            </div>
        </c:forEach>
    </div>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>
