<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Product List</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"> 
<style>
/* CSS Tùy Chỉnh */
body {
	background-color: #f4f7f6;
	padding: 20px;
}

.product-table-container {
	background-color: #ffffff;
	border-radius: 10px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
	padding: 20px;
}

/* Style cho bảng */
.table th {
	background-color: #e9ecef; /* Màu xám nhẹ cho tiêu đề */
	font-weight: 600;
	color: #34495e;
	border-bottom: 2px solid #dee2e6;
}

.product-photo {
	width: 80px;
	height: 80px;
	object-fit: cover; /* Đảm bảo hình ảnh vừa vặn mà không bị kéo giãn */
	border-radius: 5px;
	box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
}

.action-link {
	color: #3498db; /* Màu xanh dương hiện đại */
	text-decoration: none;
	transition: color 0.2s ease;
}

.action-link:hover {
	color: #2980b9;
}
</style>
</head>
<body>
	<div class="container product-table-container">
		<h3 class="mb-4 text-center" style="color: #2c3e50;">DANH SÁCH SẢN PHẨM</h3>

		<table class="table table-striped table-hover align-middle">
			<thead class="table-light">
				<tr>
					<th scope="col">ID</th>
					<th scope="col">ẢNH</th>
					<th scope="col">TÊN SẢN PHẨM</th>
					<th scope="col" class="text-nowrap">NGÀY TẠO</th>
					<th scope="col" class="text-end">GIÁ</th>
					<th scope="col" class="text-center">HÀNH ĐỘNG</th>
				</tr>
			</thead>
			<tbody>
				<c:forEach var="item" items="${items}">
					<tr>
						<td>${item.id}</td>

						<td>
							<img
								src="https://hoanghamobile.com/Uploads/2024/04/24/dien-thoai-di-dong-29.jpg"
								alt="${item.name}" class="product-photo">
						</td>

						<td class="fw-bold">${item.name}</td>
						
						<td>
							<fmt:formatDate value="${item.createDate}" pattern="dd-MM-yyyy"/>
						</td>
						
						<td class="text-end fw-bold" style="color: #e74c3c;">
							<fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
						</td>

						<td class="text-center">
							<a href="/category/edit/${item.id}" class="action-link">
								<i class="fas fa-edit me-1"></i> Sửa
							</a>
						</td>
					</tr>
				</c:forEach>
			</tbody>
		</table>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
		crossorigin="anonymous"></script>
</body>
</html>