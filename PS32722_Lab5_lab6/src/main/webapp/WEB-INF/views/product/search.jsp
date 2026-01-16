<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<head>
	<meta charset="UTF-8">
	<title>Tìm Kiếm Sản Phẩm Theo Khoảng Giá</title>
	<style>
		:root {
			--primary-color: #0d6efd;
			--success-color: #198754;
			--light-bg: #f8f9fa;
		}

		body {
			padding-top: 30px;
			background-color: var(--light-bg);
		}
		
		.container-custom {
			background-color: #ffffff;
			padding: 40px;
			border-radius: 12px;
			box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
			max-width: 900px;
			margin: auto;
		}
		
		h2 {
			font-weight: 700;
			color: #343a40;
			margin-bottom: 30px;
		}

		/* Form Tìm kiếm theo Giá */
		.search-price-form {
			background-color: #e9ecef; /* Nền xám nhẹ cho form */
			padding: 20px;
			border-radius: 10px;
			margin-bottom: 30px;
			box-shadow: 0 2px 5px rgba(0, 0, 0, 0.05);
			display: flex;
			gap: 15px;
			align-items: center;
		}
		
		/* Input fields */
		.search-price-form input {
			border-radius: 6px;
			padding: 10px;
			flex-grow: 1;
			border: 1px solid #ced4da;
		}
		
		/* Search button */
		.search-price-form button {
			font-weight: 600;
			padding: 10px 25px;
			border-radius: 6px;
			background-color: var(--success-color); /* Green */
			color: white;
			border: none;
			transition: background-color 0.2s;
		}
		
		.search-price-form button:hover {
			background-color: #1e7e34;
		}

		/* Nút Quay Lại (thea) */
		.btn-back-home {
			display: inline-block;
			font-weight: 500;
			padding: 8px 18px;
			border-radius: 6px;
			transition: all 0.2s;
			margin-bottom: 25px;
			background-color: #6c757d; /* Darker background for distinction */
			color: white;
			text-decoration: none;
		}
		
		.btn-back-home:hover {
			background-color: #5a6268;
			color: white;
			transform: translateY(-1px);
		}

		/* Bảng */
		.table-product thead th {
			background-color: var(--primary-color);
			color: white;
			font-weight: 600;
			text-transform: uppercase;
		}
		
		.table-product img {
			border-radius: 4px;
			border: 1px solid #ddd;
		}
		
		.price-col {
			font-weight: 700;
			color: #dc3545; /* Màu đỏ cho giá */
			font-size: 1.05rem;
		}
	</style>
</head>
<body>
	<div class="container container-custom">
		<h2 class="text-center">
			<i class="bi bi-currency-dollar me-2"></i> TÌM KIẾM SẢN PHẨM THEO KHOẢNG GIÁ
		</h2>
		
		<form action="/product/search" method="post" class="search-price-form">
			<label class="fw-bold m-0 text-dark">Phạm vi Giá:</label>
			<input name="min" value="${param.min}" placeholder="Giá Thấp Nhất (Min Price)" type="number" min="0" class="form-control">
			<input name="max" value="${param.max}" placeholder="Giá Cao Nhất (Max Price)" type="number" min="0" class="form-control">
			<button type="submit">
				<i class="bi bi-search me-1"></i> Tìm Kiếm
			</button>
		</form>

		<a class="btn-back-home" href="/">
			<i class="bi bi-arrow-left-circle-fill"></i> Quay Lại Trang Chủ
		</a>
		
		<c:if test="${not empty param.min or not empty param.max}">
			<div class="alert alert-info mb-4" role="alert">
				<i class="bi bi-info-circle me-2"></i>
				Kết quả tìm kiếm cho khoảng giá từ 
				<strong><fmt:formatNumber value="${param.min}" pattern="#,##0" /> VNĐ</strong> đến 
				<strong><fmt:formatNumber value="${param.max}" pattern="#,##0" /> VNĐ</strong>.
			</div>
		</c:if>

		<div class="table-responsive">
			<table class="table table-striped table-hover table-bordered align-middle table-product">
				<thead class="table-dark">
					<tr>
						<th scope="col" width="5%">#ID</th>
						<th scope="col" class="text-center" width="15%">Ảnh</th>
						<th scope="col" width="40%">Tên Sản Phẩm</th>
						<th scope="col" width="20%">Ngày Tạo</th>
						<th scope="col" width="20%">Giá</th>
					</tr>
				</thead>
				<tbody>
					<c:forEach var="item" items="${items}">
						<tr>
							<td class="text-center text-muted">${item.id}</td>
							<td class="text-center">
								<img
									src="https://hoanghamobile.com/Uploads/2024/04/24/dien-thoai-di-dong-29.jpg"
									alt="Ảnh sản phẩm" style="height: 50px; width: 120px; object-fit: cover;">
							</td>
							
							<td class="fw-bold">${item.name}</td>
							<td class="text-secondary">${item.createDate}</td>
							<td class="text-end price-col">
								<fmt:formatNumber value="${item.price}" pattern="#,##0" /> VNĐ
							</td>
						</tr>
					</c:forEach>
					<c:if test="${empty items}">
						<tr>
							<td colspan="5" class="text-center text-muted py-3">
								<i class="bi bi-info-circle me-2"></i> Không tìm thấy sản phẩm nào trong phạm vi giá này.
							</td>
						</tr>
					</c:if>
				</tbody>
			</table>
		</div>
	</div>
	
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>