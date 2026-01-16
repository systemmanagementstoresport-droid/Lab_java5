<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Mục Lục Bài Tập Lab 1 - Java 5</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet" crossorigin="anonymous">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<style>
/* Custom Styles */
body {
	background-color: #f0f2f5; /* Nền nhẹ */
	font-family: 'Roboto', sans-serif;
	padding-top: 50px;
}

.lab-card {
	max-width: 600px;
	margin: 0 auto;
	border: none;
	border-radius: 15px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
	transition: transform 0.3s ease-in-out;
}

.lab-card:hover {
	transform: translateY(-3px);
}

.card-header-custom {
	background-color: #ffc107; /* Màu vàng (Orange) nổi bật cho Lab 1 */
	color: #343a40; /* Chữ tối màu */
	padding: 20px;
	border-radius: 15px 15px 0 0;
}

.exercise-item {
	padding: 15px 20px;
	border-bottom: 1px solid #eee;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.exercise-item:last-child {
	border-bottom: none;
}

.exercise-item h5 {
	font-size: 1.1rem;
	font-weight: 600;
	color: #34495e;
	margin-bottom: 0;
}

/* Nút Xem Bài */
.btn-view {
	font-weight: 600;
	padding: 8px 30px;
	background-color: #28a745; /* Green */
	color: white;
	border: none;
	border-radius: 8px;
	transition: background-color 0.2s, transform 0.2s;
}

.btn-view:hover {
	background-color: #1e7e34;
	color: white;
	transform: scale(1.05);
}
</style>
</head>
<body>
	<div class="container">
		<div class="card lab-card">
			<div class="card-header-custom">
				<h2 class="m-0 text-center fw-bold">
					<i class="fas fa-cubes me-2"></i> DANH SÁCH BÀI TẬP LAB 1
				</h2>
			</div>
			<div class="card-body p-0">
				
				<div class="exercise-item">
					<div>
						<h5>Bài 1: Say Hello (Trang tĩnh)</h5>
						<p class="text-muted small m-0">Trang chào mừng/Kiểm tra Controller cơ bản.</p>
					</div>
					<a href="/hello" class="btn-view text-decoration-none">
						<i class="fas fa-eye me-2"></i> Xem Bài
					</a>
				</div>

				<div class="exercise-item">
					<div>
						<h5>Bài 2: Student Form</h5>
						<p class="text-muted small m-0">Nhập thông tin sinh viên.</p>
					</div>
					<a href="/student/form" class="btn-view text-decoration-none">
						<i class="fas fa-eye me-2"></i> Xem Bài
					</a>
				</div>
				
				<div class="exercise-item">
					<div>
						<h5>Bài 3: User Information</h5>
						<p class="text-muted small m-0">Xử lý form thông tin người dùng.</p>
					</div>
					<a href="user" class="btn-view text-decoration-none">
						<i class="fas fa-eye me-2"></i> Xem Bài
					</a>
				</div>
				
			</div>
		</div>
	</div>
	
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>