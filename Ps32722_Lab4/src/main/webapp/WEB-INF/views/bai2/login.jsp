<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1">
<title>Đăng Nhập - Login</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
	crossorigin="anonymous">
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"> 
<style>
/* CSS TÙY CHỈNH CHO GIAO DIỆN HIỆN ĐẠI */
body {
	font-family: 'Poppins', sans-serif; /* Sử dụng font hiện đại */
}

/* Đảm bảo Form nằm giữa màn hình */
.h-custom-full {
	min-height: 100vh;
	background-color: #f4f7f6; /* Nền nhẹ */
}

/* Style cho khối đăng nhập chính */
.login-card {
	background: #ffffff;
	border-radius: 15px;
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
	padding: 40px;
}

/* Style cho các trường input */
.form-control-lg {
	border-radius: 8px;
	height: 55px;
}

/* Màu sắc chủ đạo */
.btn-primary {
	background-color: #3498db !important; /* Xanh dương */
	border-color: #3498db !important;
	transition: background-color 0.3s ease;
}

.btn-primary:hover {
	background-color: #2980b9 !important;
}

/* Thông báo lỗi */
.alert-message {
	background-color: #fce8e8;
	color: #d9534f;
	border: 1px solid #d9534f;
	border-radius: 5px;
	padding: 10px;
	margin-bottom: 20px;
	display: block;
	font-weight: 500;
}

/* Footer gọn gàng */
.footer-login {
	background-color: #2c3e50; /* Màu tím than cho Footer */
}

.footer-login a {
	color: #ecf0f1;
	font-size: 1.2rem;
}
</style>
</head>
<body>
<section class="h-custom-full d-flex align-items-center justify-content-center">
    <div class="container-fluid">
        <div class="row d-flex justify-content-center align-items-center">
            
            <div class="col-md-9 col-lg-6 col-xl-5 d-none d-lg-block">
                <img src="https://mdbcdn.b-cdn.net/img/Photos/new-templates/bootstrap-login-form/draw2.webp"
                    class="img-fluid" alt="Login image">
            </div>
            
            <div class="col-md-8 col-lg-6 col-xl-4 offset-xl-1">
                <div class="login-card">
                    <h2 class="mb-4 fw-bold text-center" style="color: #34495e;">ĐĂNG NHẬP HỆ THỐNG</h2>

                    <c:if test="${not empty message}">
                        <small class="alert-message">${message}</small>
                    </c:if>

                    <form method="post" action="/account/login" enctype="multipart/form-data">
                        
                        <div class="form-floating mb-4">
                            <input name="username" type="text" id="usernameInput" class="form-control form-control-lg"
                                placeholder="Tên đăng nhập" required />
                            <label for="usernameInput"><i class="fas fa-user me-2"></i> Tên đăng nhập</label>
                        </div>

                        <div class="form-floating mb-4">
                            <input name="password" type="password" id="passwordInput"
                                class="form-control form-control-lg" placeholder="Mật khẩu" required />
                            <label for="passwordInput"><i class="fas fa-lock me-2"></i> Mật khẩu</label>
                        </div>
                        
                        <div class="mb-4">
                            <label for="avatarInput" class="form-label">
                                <i class="fas fa-camera me-2"></i> Tải lên Avatar
                            </label>
                            <input name="attach" type="file" id="avatarInput"
                                class="form-control form-control-lg" />
                        </div>

                        <div class="d-flex justify-content-between align-items-center mb-4">
                            <div class="form-check">
                                <input name="remember" class="form-check-input me-2" type="checkbox" value="true"
                                    id="rememberMeCheckbox" />
                                <label class="form-check-label" for="rememberMeCheckbox">
                                    Ghi nhớ đăng nhập
                                </label>
                            </div>
                            <a href="#!" class="text-decoration-none" style="color: #3498db;">Quên mật khẩu?</a>
                        </div>

                        <div class="text-center text-lg-start mt-4 pt-2">
                            <button type="submit" class="btn btn-primary btn-lg w-100">
                                ĐĂNG NHẬP
                            </button>
                        </div>
                        
                        <p class="small fw-bold mt-4 pt-1 mb-0 text-center">
                            Chưa có tài khoản? <a href="#!" class="link-danger text-decoration-none">Đăng ký ngay</a>
                        </p>

                    </form>
                </div>
            </div>
        </div>
    </div>
</section>

<div class="footer-login d-flex flex-column flex-md-row text-center text-md-start justify-content-between py-4 px-4 px-xl-5">
    <div class="text-white mb-3 mb-md-0">
        Copyright © 2025. All rights reserved.
    </div>
    
    <div>
        <a href="#!" class="text-white me-4"><i class="fab fa-facebook-f"></i></a>
        <a href="#!" class="text-white me-4"><i class="fab fa-twitter"></i></a>
        <a href="#!" class="text-white me-4"><i class="fab fa-google"></i></a>
        <a href="#!" class="text-white"><i class="fab fa-linkedin-in"></i></a>
    </div>
</div>

<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
	crossorigin="anonymous"></script>
</body>
</html>