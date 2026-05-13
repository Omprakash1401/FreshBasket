<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Grocery - FreshBasket</title>
    <link rel="stylesheet" type="text/css" href="../css/style.css">
</head>
<body>

<jsp:include page="header.jsp" />

<div class="form-container">
	
	<p style="color:orange;text-align:center">${msg}</p>
    <h2>Add New Grocery Item</h2>
    <form action="/add-grocery" method="post">
        
        <label for="name">Product Name</label>
        <input type="text" id="name" name="name" required>

		<label for="category">Category</label>
		<select id="category" name="category" required>
		    <option value="" disabled selected>-- Select Category --</option>
		    <option value="Fruit">Fruit</option>
		    <option value="Vegetable">Vegetable</option>
		    <option value="Dairy">Dairy</option>
		    <option value="Beverage">Beverage</option>
		    <option value="Snacks">Snacks</option>
		    <option value="Bakery">Bakery</option>
		    <option value="Staples">Staples</option>
		</select>


        <label for="price">Price (₹)</label>
        <input type="number" step="0.01" id="price" name="price" required>

        <label for="quantity">Stock Quantity</label>
        <input type="number" id="quantity" name="quantity" required>

        <label for="netWeight">Net Weight</label>
        <input type="text" id="netWeight" name="netWeight" placeholder="e.g., 1kg, 500ml" required>

		<label for="imageUrl">Image File Name</label>
		 <input type="text" id="imageUrl" name="imageUrl" placeholder="image.jpg" required>

        <button type="submit" class="btn">Add Grocery</button>
    </form>
</div>

<jsp:include page="footer.jsp" />

</body>
</html>
