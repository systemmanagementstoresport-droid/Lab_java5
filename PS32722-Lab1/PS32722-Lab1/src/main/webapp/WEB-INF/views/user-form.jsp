<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Thông Tin Người Dùng (Lab 1 - Bài 3)</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet" crossorigin="anonymous">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<style>
    body {
        background-color: #f0f2f5; /* Nền nhẹ nhàng */
        font-family: 'Roboto', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
        flex-direction: column;
    }
    .login-card {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 400px;
        text-align: center;
    }
    h1 {
        color: #007bff; /* Primary color */
        font-weight: 700;
        margin-bottom: 30px;
    }
    .btn-submit {
        font-weight: 600;
        padding: 10px 30px;
        border-radius: 8px;
    }
    .back-link {
        margin-top: 30px;
        color: #6c757d;
        text-decoration: none;
        font-weight: 500;
    }
    .back-link:hover {
        color: #495057;
    }
</style>
</head>
<body>
    <div class="login-card">
        <h1><i class="fas fa-lock me-2"></i> Đăng Nhập</h1>
        
        <form action="create" method="post">
            
            <div class="input-group mb-3">
                <span class="input-group-text"><i class="fas fa-user"></i></span>
                <input type="text" name="username" class="form-control" placeholder="Tên đăng nhập (username)">
            </div>
            
            <div class="input-group mb-4">
                <span class="input-group-text"><i class="fas fa-key"></i></span>
                <input type="password" name="password" class="form-control" placeholder="Mật khẩu (password)">
            </div>
            
            <div class="d-grid">
                <button type="submit" class="btn btn-primary btn-submit">
                    <i class="fas fa-sign-in-alt me-2"></i> Xác Nhận (OK)
                </button>
            </div>
        </form>
    </div>
    
    <a href="/" class="back-link">
        <i class="fas fa-arrow-left me-1"></i> Quay lại Mục lục
    </a>
    
    <script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>