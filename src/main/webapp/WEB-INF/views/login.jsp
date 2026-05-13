<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - FreshBasket</title>
    <link rel="stylesheet" type="text/css" href="../css/login.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="form-container">
	<p style="color:black;text-align:center">${msg}</p>
    <h2>Login to FreshBasket</h2>
    <form action="/verifyLogin" method="post">
        <label for="username">Username / Email</label>
        <input type="text" id="username" name="username" required>

        <label for="password">Password</label>
        <input type="password" id="password" name="password" minlength="6" required>

        <button type="submit" class="btn">Login</button>
    </form>

    <p class="form-footer">
        Don’t have an account? <a href="/get-signUpPage">Sign up</a>
    </p>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>
