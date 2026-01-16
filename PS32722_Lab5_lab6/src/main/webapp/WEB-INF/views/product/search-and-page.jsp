<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
<head>
	<meta charset="UTF-8">
	<title>Tìm Kiếm & Phân Trang Sản Phẩm</title>
	<style>
		:root {
			--primary-color: #0d6efd;
			--success-color: #28a745;
			--search-shadow: 3px 3px 20px rgba(40, 167, 69, 0.4); /* Green Shadow for input */
		}

		body {
			padding-top: 30px;
			background-color: #f8f9fa;
		}
		
		.container {
			background-color: #ffffff;
			padding: 30px;
			border-radius: 10px;
			box-shadow: 0 4px 15px rgba(0, 0, 0, 0.05);
		}

		/* Styling cho nút quay lại (Đổi tên thea thành btn-back) */
		.btn-back {
			display: inline-block;
			padding: 8px 18px;
			background-color: var(--success-color); /* Green */
			color: white;
			text-decoration: none;
			font-size: 16px;
			border-radius: 6px;
			transition: background-color 0.3s ease;
			margin-bottom: 25px;
			font-weight: 500;
		}

		.btn-back:hover {
			background-color: #1e7e34; /* Darker Green */
			color: white;
			transform: translateY(-1px);
		}
		
		/* Form tìm kiếm */
		.search-container {
			text-align: center;
			margin-bottom: 30px;
			display: flex;
			justify-content: center;
			gap: 10px;
		}

		.search-container input {
			border-radius: 12px;
			box-shadow: var(--search-shadow);
			border: 1px solid #ced4da;
			padding: 8px 15px;
			flex-grow: 0; /* Không cho input chiếm hết */
			width: 300px; /* Độ rộng cố định */
			transition: all 0.3s;
		}
		
		.search-container input:focus {
			box-shadow: 0 0 0 0.25rem rgba(40, 167, 69, 0.25); /* Focus nhẹ */
		}
		
		.search-container button {
			border-radius: 12px;
			border: none;
			background-color: #ffc107; /* Orange */
			padding: 8px 20px;
			font-weight: 600;
			color: #343a40;
			transition: background-color 0.3s;
		}
		
		.search-container button:hover {
			background-color: #e0a800; /* Darker Orange */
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
		}

		/* Phân trang */
		.pagination .page-item.active .page-link {
			background-color: var(--primary-color);
			border-color: var(--primary-color);
		}
		
		/* Thông tin phân trang */
		.list-group-info {
			margin-top: 30px;
		}
		
		.list-group-info .list-group-item {
			display: flex;
			justify-content: space-between;
			align-items: center;
			font-weight: 500;
		}
		
		.list-group-info strong {
			color: var(--primary-color);
			font-weight: 700;
		}
	</style>
</head>
<body>
	<div class="container">
		<h2 class="mb-4 text-center text-primary fw-bold">Tìm Kiếm & Phân Trang Sản Phẩm</h2>
		
		<div class="search-container">
			<form action="/product/search-and-page" method="post" class="d-flex align-items-center">
				<input name="keywords" value="${keywords}" placeholder="Nhập từ khóa tìm kiếm..." type="text">
				<button type="submit">
					<i class="bi bi-search me-1"></i> Search
				</button>
			</form>
		</div>
		
		<a class="btn-back" href="/">
			<i class="bi bi-arrow-left-circle-fill"></i> Quay Lại
		</a>
		
		<div class="table-responsive">
			<table class="table table-striped table-hover table-bordered align-middle table-product">
				<thead class="table-dark">
					<tr>
						<th scope="col" width="10%">#ID</th>
						<th scope="col" class="text-center" width="15%">Ảnh</th>
						<th scope="col" width="40%">Tên Sản Phẩm</th>
						<th scope="col" width="15%">Ngày Tạo</th>
						<th scope="col" width="20%">Giá</th>
					</tr>
				</thead>
				<tbody>
				<c:forEach var="item" items="${page.content}">
					<tr>
						<td class="text-muted text-center">${item.id}</td>
						<td class="text-center">
							<img
								src="https://hoanghamobile.com/Uploads/2024/04/24/dien-thoai-di-dong-29.jpg"
								alt="Ảnh sản phẩm" style="height: 50px; width: 120px; object-fit: cover;">
						</td>
						
						<td class="fw-bold">${item.name}</td>
						<td class="text-secondary">${item.createDate}</td>
						<td class="fw-bolder text-danger">
							<fmt:formatNumber value="${item.price}" pattern="#,##0" /> VNĐ
						</td>
					</tr>
				</c:forEach>
				<c:if test="${empty page.content}">
					<tr>
						<td colspan="5" class="text-center text-muted py-3">
							<i class="bi bi-info-circle me-2"></i> Không tìm thấy sản phẩm nào.
						</td>
					</tr>
				</c:if>
			</tbody>
			</table>
		</div>

		<nav aria-label="Page navigation example" class="mb-4">
			<ul class="pagination justify-content-center">
				<li class="page-item <c:if test="${page.first}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page?p=0&keywords=${keywords}">
						<i class="bi bi-chevron-bar-left"></i> First
					</a>
				</li>
				<li class="page-item <c:if test="${page.first}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page?p=${page.number - 1}&keywords=${keywords}">
						<i class="bi bi-chevron-left"></i> Previous
					</a>
				</li>
				
				<li class="page-item active">
					<a class="page-link" href="#">${page.number + 1} / ${page.totalPages}</a>
				</li>
				
				<li class="page-item <c:if test="${page.last}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page?p=${page.number + 1}&keywords=${keywords}">
						Next <i class="bi bi-chevron-right"></i>
					</a>
				</li>
				<li class="page-item <c:if test="${page.last}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page?p=${page.totalPages - 1}&keywords=${keywords}">
						Last <i class="bi bi-chevron-bar-right"></i>
					</a>
				</li>
			</ul>
		</nav>


		<div class="list-group list-group-info">
			<div class="list-group-item list-group-item-primary">
				<h5 class="mb-0 fw-bold">Chi Tiết Phân Trang</h5>
			</div>
			<div class="list-group-item">
				<span>Số thực thể hiện tại trên trang:</span>
				<strong>${page.numberOfElements }</strong>
			</div>
			<div class="list-group-item">
				<span>Trang số (bắt đầu từ 0):</span>
				<strong>${page.number }</strong>
			</div>
			<div class="list-group-item">
				<span>Kích thước trang:</span>
				<strong>${page.size }</strong>
			</div>
			<div class="list-group-item">
				<span>Tổng số thực thể:</span>
				<strong>${page.totalElements }</strong>
			</div>
			<div class="list-group-item">
				<span>Tổng số trang:</span>
				<strong>${page.totalPages }</strong>
			</div>
		</div>
	</div>
	
	<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
