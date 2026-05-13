<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>Your Bill - FreshBasket</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="bill-container">
    <h2>Your Bill</h2>

    <c:if test="${empty cartItems}">
        <p>No items in the cart! <a href="/shop" class="continue-btn">Continue Shopping</a></p>
    </c:if>

    <c:if test="${not empty cartItems}">
        <table>
            <tr>
                <th>Item</th>
                <th>Price</th>
                <th>Quantity</th>
                <th>Subtotal</th>
            </tr>
            <c:forEach var="item" items="${cartItems}">
                <tr>
                    <td>${item.groceryName}</td>
                    <td>₹${item.price}</td>
                    <td>${item.quantity}</td>
                    <td>₹${item.price * item.quantity}</td>
                </tr>
            </c:forEach>
        </table>

        <div class="bill-footer">
			
			<a href="/cart" class="back-btn">← Back to Cart</a>
            <h3>Total: ₹${total}</h3>
			<button onclick="window.print()"
				style="display: inline-block; margin-right: 10px; padding: 10px 15px; background: #28a745; color: #fff; border: none; border-radius: 5px; cursor: pointer;">
				⬇ Download Invoice</button>
			            
            <form action="/placeOrder" method="post">
                <button type="submit" class="pay-btn">Pay on Delivery</button>
            </form>
			
        </div>
		
		
						  
							
    </c:if>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>
