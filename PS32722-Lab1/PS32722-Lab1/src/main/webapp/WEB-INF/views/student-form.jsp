<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Nhập Thông Tin Sinh Viên</title>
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
        flex-direction: column; /* Để căn chỉnh cả nút quay lại */
    }
    .form-card {
        background-color: #ffffff;
        padding: 40px;
        border-radius: 15px;
        box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        width: 100%;
        max-width: 550px; /* Chiều rộng vừa phải */
    }
    h2 {
        color: #007bff; /* Primary color */
        font-weight: 700;
        margin-bottom: 30px;
        text-align: center;
    }
    .form-group-custom {
        margin-bottom: 20px;
    }
    .major-group {
        border: 1px solid #ced4da;
        border-radius: 8px;
        padding: 10px 15px;
    }
    .major-group .form-check-inline {
        margin-right: 15px;
    }
    .btn-action {
        font-weight: 600;
        padding: 10px 20px;
        border-radius: 8px;
        margin-right: 10px;
    }
    .back-link {
        margin-top: 30px;
        font-weight: 600;
        padding: 10px 20px;
    }
</style>
</head>
<body>
    <div class="form-card">
        <h2><i class="fas fa-edit me-2"></i> Nhập Thông Tin Sinh Viên</h2>
        
        <form method="post" action="/student/save">
            
            <div class="mb-3 form-group-custom">
                <label class="form-label fw-bold"><i class="fas fa-user me-1"></i> Họ và Tên:</label> 
                <input type="text" class="form-control" name="name" placeholder="Nhập họ và tên sinh viên...">
            </div>
            
            <div class="mb-3 form-group-custom">
                <label class="form-label fw-bold"><i class="fas fa-calculator me-1"></i> Điểm Trung Bình:</label> 
                <input type="number" class="form-control" name="mark" step="0.01" min="0" max="10" placeholder="Nhập điểm trung bình (0.00 - 10.00)">
            </div>
            
            <div class="mb-4 form-group-custom">
                <label class="form-label fw-bold"><i class="fas fa-code me-1"></i> Chuyên Ngành:</label>
                <div class="major-group">
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="major" id="majorUDPM" value="UDPM">
                        <label class="form-check-label" for="majorUDPM">Ứng dụng Phần mềm</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="major" id="majorPTPM" value="PTPM">
                        <label class="form-check-label" for="majorPTPM">Phát Triển Phần mềm</label>
                    </div>
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="major" id="majorWEB" value="WEB">
                        <label class="form-check-label" for="majorWEB">Thiết kế Web</label>
                    </div>
                </div>
            </div>
            
            <div class="d-grid gap-2 d-md-flex justify-content-md-center">
                <button type="submit" class="btn btn-success btn-action">
                    <i class="fas fa-save me-1"></i> Lưu (Save)
                </button>
                <button type="reset" class="btn btn-secondary btn-action">
                    <i class="fas fa-times me-1"></i> Hủy (Cancel)
                </button>
            </div>
            
        </form>
    </div>
    
    <a href="/" class="btn btn-outline-secondary back-link">
        <i class="fas fa-arrow-left me-2"></i> Quay lại Home
    </a>
    
    <script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		crossorigin="anonymous"></script>
</body>
</html>