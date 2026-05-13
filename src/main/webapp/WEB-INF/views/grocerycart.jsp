<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <meta charset="UTF-8">
    <title>Your Cart</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="header.jsp"/>

<div class="cart-container">
    <c:if test="${empty cartItems}">
        <div class="empty-cart">
            <h2>Your Cart is Empty 🛒</h2>
            <p>Looks like you haven't added anything yet.</p>
            <a href="/get-groceryshop" class="continue-btn">← Continue Shopping</a>
        </div>
    </c:if>

    <c:if test="${not empty cartItems}">
        <h2>Your Grocery Cart</h2>
        <table>
            <tr>
                <th>Image</th>
                <th>Item</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Subtotal</th>
                <th>Action</th>
            </tr>
            <c:forEach var="item" items="${cartItems}">
                <tr>
                    <td><img src="/images/${item.imageUrl}" alt="${item.groceryName}" class="cart-img"></td>
                    <td>${item.groceryName}</td>
                    <td>₹${item.price}</td>
                    <td>${item.quantity}</td>
                    <td>₹${item.price * item.quantity}</td>
                    <td><a href="/removeFromCart/${item.id}" class="remove-btn">Remove</a></td>
                </tr>
            </c:forEach>
        </table>

        <div class="cart-footer">
            <a href="/get-groceryshop" class="continue-btn">← Continue Shopping</a>
            <div class="bill-box">
                
                <a href="/checkout" class="proceed-btn">Proceed to Bill →</a>
            </div>
        </div>
    </c:if>
</div>
