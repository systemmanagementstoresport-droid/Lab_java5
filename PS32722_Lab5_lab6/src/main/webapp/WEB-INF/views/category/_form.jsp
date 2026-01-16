<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Product Management</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"> 
<style>
/* CSS TÙY CHỈNH */
body {
	background-color: #f4f7f6;
	font-family: 'Poppins', sans-serif;
}

.form-container-wrapper {
	padding: 30px;
}

/* Card chứa Form */
.form-card {
	background: #ffffff;
	border-radius: 12px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
	padding: 30px;
}

/* Input Styles */
.form-control {
	border-radius: 8px;
	height: 50px;
}

/* Container Buttons */
.button-container {
	display: flex;
	gap: 15px; /* Khoảng cách giữa các nút */
	justify-content: center;
	margin-top: 30px;
	flex-wrap: wrap; /* Cho phép xuống dòng trên màn hình nhỏ */
}

.btn {
	padding: 10px 20px;
	font-weight: 600;
	border-radius: 8px;
	min-width: 100px;
}

/* Phân loại màu sắc cho các nút */
.btn-create {
	background-color: #28a745; /* Green */
	border-color: #28a745;
	color: white;
}

.btn-update {
	background-color: #007bff; /* Blue */
	border-color: #007bff;
	color: white;
}

.btn-delete {
	background-color: #dc3545; /* Red */
	border-color: #dc3545;
	color: white;
}

.btn-reset {
	background-color: #6c757d; /* Secondary/Gray */
	border-color: #6c757d;
	color: white;
}

/* Link quay lại */
.back-link {
	display: inline-block;
	padding: 10px 20px;
	background-color: #3498db;
	color: white;
	text-align: center;
	text-decoration: none;
	font-size: 16px;
	border-radius: 8px;
	margin-top: 20px;
	transition: background-color 0.3s;
}

.back-link:hover {
	background-color: #2980b9;
	color: white;
}
</style>
</head>
<body>
	<div class="container form-container-wrapper">
		<h3 class="text-center mb-4" style="color: #2c3e50;">
			<i class="fas fa-box-open me-2"></i> QUẢN LÝ SẢN PHẨM
		</h3>
		<div class="row justify-content-center">
			<div class="col-lg-8 col-md-10">
				<div class="form-card">
					<form:form action="/category/index" modelAttribute="item" class="form-horizontal">
						
						<div class="mb-3 w-100">
							<label for="id" class="form-label fw-bold">ID</label>
							<form:input path="id" id="id" class="form-control" placeholder="ID sản phẩm" />
						</div>

						<div class="mb-3 w-100">
							<label for="name" class="form-label fw-bold">Tên Sản Phẩm</label>
							<form:input path="name" id="name" class="form-control" placeholder="Nhập tên sản phẩm" />
						</div>

						<div class="mb-3 w-100">
							<label for="price" class="form-label fw-bold">Giá ($)</label>
							<form:input path="price" id="price" class="form-control" placeholder="Nhập giá" />
							<form:errors path="price" cssClass="text-danger mt-1 fw-bold"></form:errors>
						</div>

						<div class="button-container w-100">
							<button type="submit" class="btn btn-create" formaction="/category/create">
								<i class="fas fa-plus-circle me-1"></i> Tạo Mới
							</button>
							<button type="submit" class="btn btn-update" formaction="/category/update">
								<i class="fas fa-sync-alt me-1"></i> Cập Nhật
							</button>
							<button type="submit" class="btn btn-delete" formaction="/category/delete/${item.id}">
								<i class="fas fa-trash-alt me-1"></i> Xóa
							</button>
							<button type="submit" class="btn btn-reset" formaction="/category/index">
								<i class="fas fa-undo me-1"></i> Đặt Lại
							</button>
						</div>
					</form:form>
					
					<div class="text-center">
						<a class="back-link" href="/"><i class="fas fa-arrow-left me-2"></i> Quay lại trang chủ</a>
					</div>
				</div>
			</div>
		</div>
	</div>

	<script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
		crossorigin="anonymous"></script>
</body>
</html>