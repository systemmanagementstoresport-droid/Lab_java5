<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Product Showroom - Hoàn Chỉnh</title>
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap" rel="stylesheet">
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"> 
<style>
/* CSS Tùy Chỉnh từ phiên bản trước */
body {
	font-family: 'Poppins', sans-serif;
	background-color: #f4f7f6;
	min-height: 100vh; /* Đảm bảo body chiếm toàn bộ chiều cao màn hình */
	display: flex;
	flex-direction: column;
}

main {
	flex-grow: 1; /* Đảm bảo nội dung chính chiếm không gian còn lại */
}

/* Các styles của product-card từ câu trả lời trước giữ nguyên... */
.product-card {
	border: none;
	border-radius: 12px;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
	overflow: hidden;
	transition: transform 0.4s ease, box-shadow 0.4s ease;
	background-color: #ffffff;
}

.product-card:hover {
	transform: scale(1.03);
	box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
}

.card-img-container {
	height: 220px;
	overflow: hidden;
	display: flex;
	align-items: center;
	justify-content: center;
	background-color: #fcfcfc;
}

.card-img-top {
	width: 100%;
	height: 100%;
	object-fit: contain;
	transition: transform 0.4s ease;
}

.product-name {
	font-weight: 600;
	color: #34495e;
	font-size: 1.1rem;
	margin-bottom: 0.5rem;
	height: 3rem;
	overflow: hidden;
}

.product-price {
	font-weight: 700;
	color: #e74c3c;
	font-size: 1.4rem;
	margin-bottom: 1rem;
}

.btn-add-to-cart {
	width: 100%;
	border-radius: 8px;
	font-weight: 600;
	background-color: #3498db;
	border: none;
	transition: background-color 0.3s ease;
}

.btn-add-to-cart:hover {
	background-color: #2980b9;
}

/* Style cho Header (Navbar) */
.navbar {
	background-color: #2c3e50; /* Màu nền Header tối */
}

.navbar-brand, .nav-link {
	color: #ecf0f1 !important; /* Màu chữ sáng */
}

.navbar-brand:hover, .nav-link:hover {
	color: #3498db !important; /* Hiệu ứng hover */
}

/* Style cho Footer */
footer {
	background-color: #34495e; /* Màu nền Footer tối */
	color: #bdc3c7; /* Màu chữ nhạt */
}

footer a {
	color: #ecf0f1;
	text-decoration: none;
}

footer a:hover {
	color: #3498db;
}
</style>
</head>
<body>
	
	<header>
		<nav class="navbar navbar-expand-lg">
			<div class="container-fluid container">
				<a class="navbar-brand fw-bold" href="#">
					<i class="fas fa-gem me-2"></i>E-Commerce Shop
				</a>
				
				<button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav" aria-controls="navbarNav" aria-expanded="false" aria-label="Toggle navigation">
					<span class="navbar-toggler-icon"></span>
				</button>
				
				
			</div>
		</nav>
	</header>
	<main>
		<section class="py-5">
			<div class="container">
				<div class="text-center mb-5 pb-3">
					<h2 class="header-title">🔥 SẢN PHẨM NỔI BẬT</h2>
				</div>

				<div class="row row-cols-1 row-cols-md-2 row-cols-lg-4 g-4">
					<c:forEach var="item" items="${item}">
						<div class="col">
							<div class="card h-100 product-card">
								<div class="card-img-container">
									<img
										src="<c:url value='/static/${item.image }'/>"
										class="card-img-top" alt="${item.name}" />
								</div>
								
								<div class="card-body d-flex flex-column">
									<div class="d-flex flex-column">
										<h5 class="product-name">${item.name}</h5>
										<div class="product-price">
											${item.price} ₫
										</div>
									</div>

									<div class="mt-auto">
										<a href="/cart/add/${item.id}" class="d-grid">
											<button class="btn btn-primary btn-add-to-cart">
												THÊM VÀO GIỎ
											</button>
										</a>
									</div>
								</div>
							</div>
						</div>
					</c:forEach>
				</div>
			</div>
		</section>
		</main>

	<footer class="mt-5 py-4">
		<div class="container">
			<div class="row">
				
				<div class="col-md-4 mb-3">
					<h5 class="text-white mb-3">Về chúng tôi</h5>
					<p style="font-size: 0.9rem;">
						Chuyên cung cấp các sản phẩm chất lượng cao với giá tốt nhất trên thị trường.
					</p>
				</div>

				<div class="col-md-4 mb-3">
					<h5 class="text-white mb-3">Liên kết nhanh</h5>
					<ul class="list-unstyled">
						<li><a href="#">Chính sách đổi trả</a></li>
						<li><a href="#">Điều khoản dịch vụ</a></li>
						<li><a href="#">Hệ thống cửa hàng</a></li>
					</ul>
				</div>

				<div class="col-md-4 mb-3">
					<h5 class="text-white mb-3">Thông tin liên hệ</h5>
					<p style="font-size: 0.9rem;">
						<i class="fas fa-map-marker-alt me-2"></i> HCM, Việt Nam<br>
						<i class="fas fa-phone me-2"></i> (84+) 123 456 789<br>
						<i class="fas fa-envelope me-2"></i> contact@example.com
					</p>
				</div>
			</div>
			
			<div class="text-center pt-3 border-top border-secondary">
				<p class="mb-0" style="font-size: 0.85rem;">&copy; 2025 E-Commerce Shop. All Rights Reserved.</p>
			</div>
		</div>
	</footer>
	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
		crossorigin="anonymous"></script>
</body>
</html>