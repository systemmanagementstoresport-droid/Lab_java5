<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Kết Quả Sinh Viên</title>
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
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 500px;
        transition: transform 0.3s ease-in-out;
    }
    .result-card:hover {
        transform: translateY(-3px);
    }
    h2 {
        color: #007bff; /* Primary color */
        font-weight: 700;
        margin-bottom: 30px;
        text-align: center;
    }
    .info-list-group .list-group-item {
        font-size: 1.1rem;
        font-weight: 500;
        padding: 15px 20px;
        border: none;
        border-bottom: 1px dashed #eee;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
    .info-list-group .list-group-item:last-child {
        border-bottom: none;
    }
    .info-value {
        font-weight: 700;
        color: #343a40;
    }
    .back-link {
        margin-top: 30px;
        font-weight: 600;
        padding: 10px 20px;
    }
</style>
</head>
<body>
    <div class="result-card">
        <h2><i class="fas fa-user-graduate me-2"></i> Kết Quả Sinh Viên</h2>
        
        <ul class="list-group info-list-group">
            <li class="list-group-item">
                <span><i class="fas fa-id-card me-2 text-primary"></i> Họ và Tên:</span>
                <span class="info-value">${name}</span>
            </li>
            <li class="list-group-item">
                <span><i class="fas fa-graduation-cap me-2 text-success"></i> Điểm (Mark):</span>
                <span class="info-value">${mark}</span>
            </li>
            <li class="list-group-item">
                <span><i class="fas fa-code-branch me-2 text-warning"></i> Chuyên Ngành:</span>
                <span class="info-value">${major}</span>
            </li>
        </ul>
    </div>
    
    <a href="/student/form" class="btn btn-outline-secondary back-link">
        <i class="fas fa-arrow-left me-2"></i> Quay lại Form
    </a>
    
    <script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>