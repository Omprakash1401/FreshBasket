
<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - FreshBasket</title>
    <link rel="stylesheet" type="text/css" href="../css/style.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="form-container">
	
	<p style="color:black;text-align:center">${msg}</p>
	`
    <h2>Create Your Account</h2>
    <form action="/add-customer" method="post">
        <label for="name">Full Name</label>
        <input type="text" id="name" name="name" required>

        <label for="username">Username</label>
        <input type="text" id="username" name="username" required>

        <label for="address">Address</label>
        <textarea id="address" name="address" required></textarea>

        <label for="mobileNo">Mobile No</label>
        <input type="text" id="mobileNo" name="mobileNo" pattern="[0-9]{10}" placeholder="10 digit number" required>

        <label for="email">Email</label>
        <input type="email" id="email" name="email" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" minlength="6" required>

        <button type="submit" class="btn">Register</button>
    </form>

    <p class="form-footer">Already have an account? <a href="login.jsp">Login here</a></p>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>
