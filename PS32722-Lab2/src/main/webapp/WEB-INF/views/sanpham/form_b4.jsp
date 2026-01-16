<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Bai 4</title>
</head>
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
    margin: 10px 10px;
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

.prev {
    text-align: center;
}
ul>li{
text-align: center;
}

</style>
<body>
	<form action="/sanpham/save" method="post">
		Name: <input name="name" /> <br>
		 Price: <input name="price" /><br>
		 Quantity:<input name="quantity" />
		<button>Save</button>

	</form>
	<ul>
		<li>${p.getName()}</li>
		<li>${p.getPrice()}</li>
		<li>${p.getQuantity()}</li>
	</ul>
	<ul>
		<li>${p2.getName()}</li>
		<li>${p2.getPrice()}</li>
		<li>${p2.getQuantity()}</li>
	</ul>
	<ul>
	
		<c:forEach var="item" items="${products}">
			<li>${item.getName()}</li>
			<li>${item.getPrice()}</li>
			<li>${item.getQuantity()}</li>
		</c:forEach>
	</ul>
	<a href="/" class="prev">Quay lai Home</a>
</body>
</html>