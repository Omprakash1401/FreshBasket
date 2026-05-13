<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<html>
<head>
    <title>All Customers</title>
    <!-- Correct path to CSS -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
<jsp:include page="header.jsp"/>

<div class="customers-container">
    <h2>All Customers</h2>
    <table class="customers-table">
        <tr>
            <th>ID</th>
            <th>Full Name</th>
            <th>Email</th>
            <th>Mobile</th>
            <th>Address</th>
        </tr>
        <c:forEach var="c" items="${customerList}">
            <tr>
                <td>${c.id}</td>
                <td>${c.name}</td>
                <td>${c.email}</td>
                <td>${c.mobileNo}</td>
                <td>${c.address}</td>
            </tr>
        </c:forEach>
    </table>
</div>

<jsp:include page="footer.jsp"/>
</body>
</html>
