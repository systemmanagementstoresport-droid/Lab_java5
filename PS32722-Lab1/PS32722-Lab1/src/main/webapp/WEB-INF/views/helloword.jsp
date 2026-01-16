<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bài 1: Gửi Lời Chào</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet" crossorigin="anonymous">
<link
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
	rel="stylesheet">
<style>
    body {
        background-color: #f8f9fa; /* Light background */
        font-family: 'Roboto', sans-serif;
        display: flex;
        justify-content: center;
        align-items: center;
        min-height: 100vh;
        margin: 0;
        flex-direction: column;
    }
    .form-card {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 450px;
        text-align: center;
    }
    h1 {
        color: #007bff; /* Primary color */
        font-weight: 700;
        margin-bottom: 30px;
    }
    .input-group {
        margin-bottom: 20px;
    }
    .btn-submit {
        font-weight: 600;
        padding: 10px 30px;
        border-radius: 8px;
    }
    .back-link {
        margin-top: 30px;
        color: #6c757d; /* Muted color */
        text-decoration: none;
        transition: color 0.2s;
    }
    .back-link:hover {
        color: #495057;
    }
</style>
</head>
<body>
    <div class="form-card">
        <h1><i class="fas fa-hand-sparkles me-2"></i> Hello Spring Boot</h1>
        
        <form action="/display" method="get">
            <div class="input-group mb-3">
                <span class="input-group-text"><i class="fas fa-user"></i></span>
                <input type="text" name="name" class="form-control" placeholder="Nhập tên của bạn...">
            </div>
            
            <button type="submit" class="btn btn-primary btn-submit">
                <i class="fas fa-paper-plane me-2"></i> Gửi
            </button>
        </form>
    </div>
    
    <a href="/" class="back-link">
        <i class="fas fa-arrow-left me-1"></i> Quay lại Home
    </a>
    
    <script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>