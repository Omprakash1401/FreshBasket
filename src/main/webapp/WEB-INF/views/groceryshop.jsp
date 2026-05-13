<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Shop - FreshBasket</title>
    <link rel="stylesheet" type="text/css" href="../css/style.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="shop-container">

    <h2>FreshBasket Shop</h2>

    <!-- Filter Form -->
    <form action="/get-groceryshop" method="get" class="filter-form">
        <label for="category">Filter by Category:</label>

        <select name="category" id="category" onchange="this.form.submit()">
            <option value="" ${empty category ? 'selected' : ''}>All</option>
            <option value="Fruit" ${category=='Fruit' ? 'selected' : ''}>Fruit</option>
            <option value="Vegetable" ${category=='Vegetable' ? 'selected' : ''}>Vegetable</option>
            <option value="Dairy" ${category=='Dairy' ? 'selected' : ''}>Dairy</option>
            <option value="Snacks" ${category=='Snacks' ? 'selected' : ''}>Snacks</option>
            <option value="Beverage" ${category=='Beverage' ? 'selected' : ''}>Beverage</option>
            <option value="Staples" ${category=='Staples' ? 'selected' : ''}>Staples</option>
        </select>
    </form>

    <!-- Grocery Grid -->
    <div class="grocery-grid">

        <c:forEach var="g" items="${groceries}">

            <div class="grocery-card">

                <img src="../images/${g.imageUrl}" alt="${g.name}">

                <h3>${g.name}</h3>

                <p>${g.netWeight}</p>

                <p class="price">₹${g.price}</p>

                <form action="/addToCart" method="post">
                    <input type="hidden" name="id" value="${g.id}">
                    <button type="submit" class="btn">
                        Add to Cart 🛒
                    </button>
                </form>

            </div>

        </c:forEach>

    </div>

</div>

<jsp:include page="footer.jsp" />

</body>
</html>