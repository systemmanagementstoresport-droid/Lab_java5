<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Chào Mừng ${USER.username}</title>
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
    }
    .welcome-card {
        background-color: #ffffff;
        padding: 50px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 600px;
        text-align: center;
        transition: transform 0.3s ease-in-out;
    }
    .welcome-card:hover {
        transform: translateY(-5px);
    }
    h1 {
        color: #198754; /* Màu xanh lá (Success) */
        font-weight: 700;
        margin-bottom: 30px;
        font-size: 2.5rem;
    }
    .username-display {
        font-size: 3rem;
        font-weight: 900;
        color: #007bff; /* Màu xanh dương (Primary) */
        display: block;
        margin-top: 15px;
    }
    .back-button {
        margin-top: 40px;
    }
</style>
</head>
<body>
    <div class="welcome-card">
        <h1>
            <i class="fas fa-handshake me-3"></i> CHÀO MỪNG TRỞ LẠI!
        </h1>
        
        <p class="text-muted fs-5">Tài khoản của bạn đã được xác nhận thành công.</p>
        
        <span class="username-display">
            ${USER.username}
        </span>
        
        <div class="back-button">
            <a href="/" class="btn btn-outline-secondary btn-lg">
                <i class="fas fa-arrow-left me-2"></i> Quay lại Home
            </a>
        </div>
    </div>
    
    <script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>