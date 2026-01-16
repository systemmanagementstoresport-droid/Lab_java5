<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Form</title>
<style>
body {
	font-family: Arial, sans-serif;
}

form {
	max-width: 400px;
	margin: 20px auto;
	padding: 20px;
	border: 1px solid #ccc;
	border-radius: 10px;
	background-color: #f9f9f9;
}

form div {
	margin-bottom: 15px;
}

label {
	margin-bottom: 5px;
	display: block;
}

input[type="text"], input[type="number"] {
	width: 100%;
	padding: 8px;
	box-sizing: border-box;
	border: 1px solid #ccc;
	border-radius: 4px;
}

button {
	padding: 10px 15px;
	background-color: #28a745;
	color: white;
	border: none;
	border-radius: 5px;
	cursor: pointer;
}

button:hover {
	background-color: #218838;
}

.error {
	color: red;
	font-weight: bold;
}

ul {
	list-style-type: none;
	padding: 0;
}

ul li {
	margin-bottom: 5px;
}

.prev {
	display: inline-block;
	margin-top: 20px;
	padding: 10px 15px;
	background-color: #007bff;
	color: white;
	text-decoration: none;
	border-radius: 5px;
}

.prev:hover {
	background-color: #0056b3;
}
.reusult>ul li {
	text-align: center;
}
.prev{
text-align: center;
}

</style>
</head>
<body>
	<form action="/product/save" method="post">
		<div>
			<label for="name">Tên Sản phẩm:</label> <input type="text" id="name"
				name="name" required />
		</div>
		<div>
			<label for="price">Giá:</label> <input type="number" id="price"
				name="price" step="0.01" required />
		</div>
		<div>
			<label for="quantity">Số Lượng:</label> <input type="number"
				id="quantity" name="quantity" step="0.01" required />
		</div>
		<div>
			<button type="submit">Save</button>
		</div>
		<div class="reusult">
			<ul>
				<li>${name}</li>
				<li>${price}</li>
				<li>${quantity}</li>
			</ul>
		</div>

	</form>

	<h3 class="error">${error}</h3>

	<a href="/" class="prev">Quay lại Home</a>
</body>
</html>
