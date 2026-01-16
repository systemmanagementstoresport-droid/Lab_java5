<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<link rel="stylesheet"
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css">
<head>
	<meta charset="UTF-8">
	<title>Quản lý Sản phẩm - Hiện đại</title>
	<style>
		:root {
			--primary-color: #007bff; /* Blue */
			--success-color: #28a745; /* Green */
			--light-bg: #f4f7f9; /* Rất nhẹ */
		}

		body {
			padding-top: 30px;
			background-color: var(--light-bg);
		}

		.app-container {
			background-color: #ffffff;
			padding: 40px;
			border-radius: 12px;
			box-shadow: 0 10px 25px rgba(0, 0, 0, 0.05), 0 3px 10px rgba(0, 0, 0, 0.03); /* Shadow nhẹ, sâu hơn */
		}
		
		h2 {
			font-weight: 700;
			color: #343a40; /* Darker text for title */
			margin-bottom: 30px;
			border-bottom: 2px solid var(--primary-color);
			display: inline-block;
			padding-bottom: 5px;
		}

		/* Styling cho nút quay lại (Đổi tên thành btn-back) */
		.btn-back {
			display: inline-block;
			padding: 8px 18px;
			background-color: var(--primary-color);
			color: white;
			text-align: center;
			text-decoration: none;
			font-size: 16px;
			border-radius: 6px;
			border: none;
			margin-bottom: 25px;
			transition: background-color 0.3s ease, transform 0.2s;
			font-weight: 500;
		}

		.btn-back:hover {
			background-color: #0056b3;
			transform: translateY(-1px);
			color: white; 
		}

		/* Form tìm kiếm */
		.search-form-container {
			margin-bottom: 25px;
		}

		.search-form-container button {
			background-color: var(--success-color);
			transition: background-color 0.3s;
			font-weight: 500;
		}

		.search-form-container button:hover {
			background-color: #1e7e34;
		}

		/* Bảng */
		.table-product {
			font-size: 0.95rem;
			--bs-table-bg-state: var(--light-bg); /* Màu sọc nhẹ */
		}

		.table-product thead th {
			background-color: #343a40; /* Màu nền tiêu đề đậm */
			color: white;
			border: none;
			vertical-align: middle;
			font-weight: 600;
			text-transform: uppercase;
		}

		.table-product tbody tr:hover {
			background-color: #e2f0ff !important; /* Hiệu ứng hover nổi bật */
			cursor: pointer;
		}

		.table-product img {
			border-radius: 4px;
			box-shadow: 0 0 5px rgba(0, 0, 0, 0.1);
		}

		/* Phân trang */
		.pagination .page-link {
			color: var(--primary-color);
			border: 1px solid #ced4da;
			transition: all 0.3s;
		}

		.pagination .page-item.active .page-link {
			background-color: var(--primary-color);
			border-color: var(--primary-color);
			color: white;
		}
		
		/* Thông tin phân trang - Card style */
		.info-card-header {
			background-color: var(--primary-color);
			color: white;
			font-weight: 600;
			border-radius: 0.25rem 0.25rem 0 0 !important;
		}

		.info-card .list-group-item {
			border-left: none;
			border-right: none;
			padding: 8px 15px;
		}
		
		.info-card strong {
			color: #495057;
			font-weight: 700;
		}
	</style>
</head>
<body>
	<div class="container app-container">
		<div class="d-flex justify-content-between align-items-center mb-4">
			<h2 class="text-start">Danh Sách Sản Phẩm</h2>
			<a class="btn-back" href="/">
				<i class="bi bi-arrow-left-circle-fill"></i> Quay Lại
			</a>
		</div>

		<div class="search-form-container">
			<form action="/product/search-and-page2" method="post" class="d-flex w-100">
				<input name="keywords" value="${keywords}" placeholder="Nhập từ khóa tìm kiếm..." class="form-control form-control-lg me-2" type="text">
				<button class="btn btn-success btn-lg" type="submit">
					<i class="bi bi-search"></i> Tìm Kiếm
				</button>
			</form>
		</div>

		
		<div class="table-responsive">
			<table class="table table-bordered table-striped table-hover align-middle table-product">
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
					<c:forEach var="item" items="${page.content}">
						<tr>
							<td class="text-center fw-bold">${item.id}</td>
							<td class="text-center">
								<img src="https://hoanghamobile.com/Uploads/2024/04/24/dien-thoai-di-dong-29.jpg"
									alt="Ảnh sản phẩm" style="height: 60px; width: 100px; object-fit: cover;">
							</td>
							<td>${item.name}</td>
							<td>${item.createDate}</td>
							<td class="text-danger fw-bold">${item.price} VNĐ</td>
						</tr>
					</c:forEach>
					<c:if test="${empty page.content}">
						<tr>
							<td colspan="5" class="text-center text-muted py-3">
								<i class="bi bi-info-circle"></i> Không tìm thấy sản phẩm nào phù hợp với từ khóa "${keywords}".
							</td>
						</tr>
					</c:if>
				</tbody>
			</table>
		</div>

		<nav aria-label="Product Page navigation" class="mb-5 mt-4">
			<ul class="pagination justify-content-center">
				<li class="page-item <c:if test="${page.first}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page1?page=0&keywords=${keywords}" aria-label="First">
						<span aria-hidden="true">&laquo; Đầu</span>
					</a>
				</li>
				<li class="page-item <c:if test="${page.first}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page1?page=${page.number - 1}&keywords=${keywords}" aria-label="Previous">
						Trước
					</a>
				</li>
				
				<li class="page-item active">
					<a class="page-link" href="#">${page.number + 1} / ${page.totalPages}</a>
				</li>
				
				<li class="page-item <c:if test="${page.last}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page1?page=${page.number + 1}&keywords=${keywords}" aria-label="Next">
						Tiếp
					</a>
				</li>
				<li class="page-item <c:if test="${page.last}">disabled</c:if>">
					<a class="page-link"
						href="/product/search-and-page1?page=${page.totalPages - 1}&keywords=${keywords}" aria-label="Last">
						<span aria-hidden="true">Cuối &raquo;</span>
					</a>
				</li>
			</ul>
		</nav>


		<div class="card info-card">
			<div class="card-header info-card-header">
				<h5 class="mb-0">📊 Chi Tiết Trạng Thái Phân Trang</h5>
			</div>
			<ul class="list-group list-group-flush">
				<li class="list-group-item d-flex justify-content-between align-items-center">
					<span>Số thực thể trên trang:</span>
					<strong>${page.numberOfElements }</strong>
				</li>
				<li class="list-group-item d-flex justify-content-between align-items-center">
					<span>Trang hiện tại (bắt đầu từ 0):</span>
					<strong>${page.number }</strong>
				</li>
				<li class="list-group-item d-flex justify-content-between align-items-center">
					<span>Kích thước trang (Size):</span>
					<strong>${page.size }</strong>
				</li>
				<li class="list-group-item d-flex justify-content-between align-items-center">
					<span>Tổng số thực thể:</span>
					<strong>${page.totalElements }</strong>
				</li>
				<li class="list-group-item d-flex justify-content-between align-items-center">
					<span>Tổng số trang:</span>
					<strong>${page.totalPages }</strong>
				</li>
			</ul>
		</div>
	</div>
	<link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">
</body>