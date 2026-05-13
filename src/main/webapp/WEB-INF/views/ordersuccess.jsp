<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order Confirmed!</title>
    <link rel="stylesheet" href="../css/style.css">
</head>
<body>
    <div class="container">
        <div class="order-success-card">
            <h1>🎉 Order Confirmed!</h1>
            <p>Thank you for your purchase. Your order has been placed successfully.</p>
            <div class="order-details">
                <h3>Order Details:</h3>
                <ul>
                    <li><strong>Order Number:</strong> <%= request.getParameter("orderId") != null ? request.getParameter("orderId") : "N/A" %></li>
                    <li><strong>Date:</strong> <%= new java.util.Date() %></li>
                </ul>
            </div>
            <p>We've sent a confirmation email with all the details to your registered email address.</p>
            <a href="/" class="home-button">Continue Shopping</a>
        </div>
    </div>
</body>
</html>