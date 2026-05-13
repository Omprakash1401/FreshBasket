<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title> FreshBasket </title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<header>
    <div class="logo">
		<img src="../images/freshbasket.jpg" alt="FreshBasket Logo" />
		<h1><a href="/"> FreshBasket </a></h1>
    </div>

    <nav>
        <ul>
            <li><a href="/">Home</a></li>
            <li><a href="/get-loginPage">Login</a></li>
        
            <li><a href="/get-allCustomers">View Customers</a></li>
			<li><a href="/get-addGrocery">Add Grocery</a></li>
            <li><a href="/get-allGrocerys">View Groceries</a></li>
            <li><a href="/get-groceryshop">Shop</a></li>
            <li><a href="/cart">Cart</a></li>
            <li><a href="/logout">Logout</a></li>
        </ul>
    </nav>
</header>
