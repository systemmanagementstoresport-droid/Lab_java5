<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product List (Paginated)</title>
    <link
        href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet"
        integrity="sha384-QWTKZyjpPEjISv5WaRU9OFeRpok6YctnYmDr5pNlyT2bRjXh0JMhjY6hW+ALEwIH"
        crossorigin="anonymous">
    <link
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
        rel="stylesheet">

    <style>
        body {
            background-color: #f4f7f6;
            font-family: 'Poppins', sans-serif;
            padding-top: 20px;
        }
        
        /* Cải thiện Bảng */
        .table-container {
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
            padding: 15px;
        }

        .table th {
            background-color: #34495e; /* Header màu tối */
            color: white;
            border-bottom: none;
        }

        .product-photo {
            width: 100px;
            height: 60px;
            object-fit: cover;
            border-radius: 5px;
        }
        
        /* Cải thiện Link Quay Lại */
        .back-link {
            display: inline-block;
            padding: 8px 18px;
            background-color: #3498db;
            color: white;
            text-align: center;
            text-decoration: none;
            font-size: 14px;
            border-radius: 5px;
            margin-bottom: 20px;
            transition: background-color 0.3s;
        }
        
        .back-link:hover {
            background-color: #2980b9;
            color: white;
        }

        /* Giao diện Thông số Phân trang */
        .pagination-info {
            background-color: #e9ecef;
            border-radius: 8px;
            padding: 15px;
        }

        .pagination-info .list-group-item {
            background-color: transparent;
            border: none;
            padding: 5px 0;
            font-size: 0.95rem;
        }
    </style>
</head>
<body>
	<div class="container">
        <a class="back-link" href="/"><i class="fas fa-arrow-left me-2"></i> Quay lại</a>
		
        <h3 class="mb-4" style="color: #2c3e50;"><i class="fas fa-table me-2"></i> Danh Sách Sản Phẩm (Phân Trang)</h3>

        <div class="table-container">
            <table class="table table-striped table-hover table-responsive-sm align-middle">
                <thead class="table-dark">
                    <tr>
                        <th scope="col">ID</th>
                        <th scope="col" class="text-center">ẢNH</th>
                        <th scope="col">TÊN</th>
                        <th scope="col" class="text-nowrap">NGÀY TẠO</th>
                        <th scope="col" class="text-end">GIÁ</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${page.content}">
                        <tr>
                            <td>${item.id}</td>
                            <td class="text-center">
                                <img
                                    src="https://hoanghamobile.com/Uploads/2024/04/24/dien-thoai-di-dong-29.jpg"
                                    alt="${item.name}" class="product-photo">
                            </td>
                            
                            <td class="fw-bold">${item.name}</td>
                            
                            <td>
                                <fmt:formatDate value="${item.createDate}" pattern="dd/MM/yyyy"/>
                            </td>
                            
                            <td class="text-end fw-bold" style="color: #e74c3c;">
                                <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty page.content}">
                         <tr><td colspan="5" class="text-center text-muted py-3">Không tìm thấy sản phẩm nào.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
        <div class="row mt-4">
            <div class="col-lg-8">
                 <nav aria-label="Page navigation example">
                    <ul class="pagination justify-content-start flex-wrap">
                        
                        <li class="page-item ${page.first ? 'disabled' : ''}">
                            <a class="page-link" href="/category/page?page=0 ">First</a>
                        </li>
                        
                        <li class="page-item ${page.first ? 'disabled' : ''}">
                            <a class="page-link" href="/category/page?page=${page.number - 1}">
                                <i class="fas fa-chevron-left"></i>
                            </a>
                        </li>
                        
                        <c:forEach begin="0" end="${page.totalPages - 1}" var="i">
                            <c:if test="${i >= page.number - 2 && i <= page.number + 2}">
                                <li class="page-item ${page.number == i ? 'active' : ''}">
                                    <a class="page-link" href="/category/page?page=${i}">${i + 1}</a>
                                </li>
                            </c:if>
                        </c:forEach>
                        
                        <li class="page-item ${page.last ? 'disabled' : ''}">
                            <a class="page-link" href="/category/page?page=${page.number + 1}">
                                <i class="fas fa-chevron-right"></i>
                            </a>
                        </li>

                        <li class="page-item ${page.last ? 'disabled' : ''}">
                            <a class="page-link" href="/category/page?page=${page.totalPages - 1}">Last</a>
                        </li>
                    </ul>
                </nav>
            </div>

            <div class="col-lg-4">
                <div class="pagination-info">
                    <h6 class="fw-bold mb-2 text-primary">THÔNG TIN PHÂN TRANG</h6>
                    <ul class="list-group">
                        <li class="list-group-item">
                            <i class="fas fa-layer-group me-2"></i> Thực thể hiện tại: <strong>${page.numberOfElements}</strong>
                        </li>
                        <li class="list-group-item">
                            <i class="fas fa-file-alt me-2"></i> Trang số: <strong>${page.number + 1} / ${page.totalPages}</strong>
                        </li>
                        <li class="list-group-item">
                            <i class="fas fa-arrows-alt-h me-2"></i> Kích thước trang: <strong>${page.size}</strong>
                        </li>
                        <li class="list-group-item">
                            <i class="fas fa-database me-2"></i> Tổng thực thể: <strong>${page.totalElements}</strong>
                        </li>
                    </ul>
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