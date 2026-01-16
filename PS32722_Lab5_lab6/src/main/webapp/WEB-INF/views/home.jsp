<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mục Lục Bài Tập Lab 5 & 6</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet" crossorigin="anonymous">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<style>
/* Custom Styles for Dashboard Look */
body {
	background-color: #f4f7f9; /* Nền nhẹ nhàng */
	font-family: 'Roboto', sans-serif;
	padding-top: 30px;
}

.main-title {
	color: #1f305e;
	font-weight: 700;
	margin-bottom: 40px;
}

.lab-card {
	border-radius: 15px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.08);
	transition: transform 0.3s ease-in-out;
}

.lab-card:hover {
	transform: translateY(-5px);
}

/* Header Lab 5 - Màu Xanh Lá */
.lab5-header {
	background-color: #28a745;
	color: white;
	border-radius: 15px 15px 0 0;
}

/* Header Lab 6 - Màu Cam */
.lab6-header {
	background-color: #ffc107;
	color: #343a40; /* Chữ tối màu trên nền cam */
	border-radius: 15px 15px 0 0;
}

.exercise-item {
	padding: 10px 0;
	border-bottom: 1px dashed #eee;
}

.exercise-item:last-child {
	border-bottom: none;
}

.exercise-item h5 {
	font-size: 1rem;
	font-weight: 600;
	color: #34495e;
	margin-bottom: 5px;
}

/* Nút xem bài tập */
.btn-view {
	font-weight: 600;
	padding: 8px 30px;
	border-radius: 8px;
	min-width: 120px;
	transition: all 0.2s;
}

/* Nút xem bài tập Lab 5 (Primary - Xanh dương) */
.lab5-view-btn {
	background-color: #007bff;
	border-color: #007bff;
}

.lab5-view-btn:hover {
	background-color: #0056b3;
	border-color: #0056b3;
	transform: scale(1.05);
}

/* Nút xem bài tập Lab 6 (Success - Xanh lá đậm) */
.lab6-view-btn {
	background-color: #198754;
	border-color: #198754;
}

.lab6-view-btn:hover {
	background-color: #157347;
	border-color: #157347;
	transform: scale(1.05);
}
</style>
</head>
<body>
	<div class="container">
		<h1 class="main-title text-center mb-5">
			<i class="fas fa-flask me-3"></i> MỤC LỤC BÀI TẬP JAVA 5 (LAB 5 &amp; 6)
		</h1>

		<div class="row g-4">
			<div class="col-md-6">
				<div class="card lab-card">
					<div class="card-header py-3 lab5-header">
						<h3 class="m-0 text-center fw-bold">
							<i class="fas fa-laptop-code me-2"></i> DANH SÁCH BÀI TẬP LAB 5
						</h3>
					</div>
					<div class="card-body p-4">
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 1: Manager Products (Quản lý Sản phẩm)</h5>
								<p class="text-muted small m-0">CRUD cơ bản.</p>
							</div>
							<a href="/category/index" class="btn btn-view lab5-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 2: Sort by Products (Sắp xếp)</h5>
								<p class="text-muted small m-0">Sắp xếp dữ liệu theo trường.</p>
							</div>
							<a href="/category1/sort" class="btn btn-view lab5-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 3: Phân trang (Pagination)</h5>
								<p class="text-muted small m-0">Hiển thị dữ liệu theo trang.</p>
							</div>
							<a href="/category/page" class="btn btn-view lab5-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>

					</div>
				</div>
			</div>
			
			<div class="col-md-6">
				<div class="card lab-card">
					<div class="card-header py-3 lab6-header">
						<h3 class="m-0 text-center fw-bold">
							<i class="fas fa-database me-2"></i> DANH SÁCH BÀI TẬP LAB 6
						</h3>
					</div>
					<div class="card-body p-4">
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 1: Search Price (Tìm theo giá)</h5>
								<p class="text-muted small m-0">Tìm kiếm sản phẩm theo khoảng giá.</p>
							</div>
							<a href="/product/search" class="btn btn-view lab6-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 2: Search and Page (Tìm & Phân trang)</h5>
								<p class="text-muted small m-0">Kết hợp tìm kiếm và phân trang.</p>
							</div>
							<a href="/product/search-and-page" class="btn btn-view lab6-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 3: Tồn Kho Theo Loại (Report)</h5>
								<p class="text-muted small m-0">Thống kê tồn kho theo danh mục.</p>
							</div>
							<a href="/report/inventory-by-category" class="btn btn-view lab6-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 4: Search Price (JPQL)</h5>
								<p class="text-muted small m-0">Tìm kiếm bằng JPQL trong Repository.</p>
							</div>
							<a href="/product/search1" class="btn btn-view lab6-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 5: Search & Page (JPQL)</h5>
								<p class="text-muted small m-0">Phân trang kết hợp tìm kiếm JPQL.</p>
							</div>
							<a href="/product/search-and-page1" class="btn btn-view lab6-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>
						
						<div class="exercise-item d-flex justify-content-between align-items-center">
							<div>
								<h5>Bài 6: Find ID or Name</h5>
								<p class="text-muted small m-0">Tìm kiếm linh hoạt theo ID hoặc Tên.</p>
							</div>
							<a href="/product/search-and-page2" class="btn btn-view lab6-view-btn text-white">
								<i class="fas fa-eye me-2"></i> Xem Bài
							</a>
						</div>

					</div>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>