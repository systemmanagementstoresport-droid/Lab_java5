<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Thông Báo Chào Mừng</title>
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
    .result-card {
        background-color: #ffffff;
        padding: 50px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 500px;
        text-align: center;
        transition: transform 0.3s ease-in-out;
    }
    .result-card:hover {
        transform: translateY(-3px);
    }
    h1 {
        color: #198754; /* Màu xanh lá (Success) */
        font-weight: 700;
        margin-bottom: 20px;
        font-size: 2.5rem;
        word-wrap: break-word; /* Đảm bảo tên dài không làm hỏng layout */
    }
    .back-button {
        margin-top: 30px;
    }
</style>
</head>
<body>
    <div class="result-card">
        <i class="fas fa-check-circle text-success mb-4" style="font-size: 3rem;"></i>
        <h1>
            ${name}
        </h1>
        
        <p class="text-muted">Thông điệp của bạn đã được gửi thành công!</p>
        
        <div class="back-button">
            <a href="/hello" class="btn btn-outline-secondary btn-lg">
                <i class="fas fa-arrow-left me-2"></i> Quay lại Form
            </a>
        </div>
    </div>
    
    <script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>