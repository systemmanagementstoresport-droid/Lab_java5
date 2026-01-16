<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Product List & Sorting</title>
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
        }
        
        /* Container cho thanh Sắp xếp */
        .sort-bar-container {
            background-color: #ffffff;
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 2px 10px rgba(0, 0, 0, 0.05);
        }
        
        /* Nút quay lại gọn gàng hơn */
        .back-link {
            display: inline-block;
            padding: 8px 18px;
            background-color: #3498db; /* Xanh dương */
            color: white;
            text-align: center;
            text-decoration: none;
            font-size: 14px;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .back-link:hover {
            background-color: #2980b9;
            color: white;
        }
        
        /* Hình ảnh sản phẩm */
        .product-photo {
            width: 100px;
            height: 60px;
            object-fit: cover;
            border-radius: 3px;
        }
        
        .table-custom-header {
            background-color: #34495e; /* Màu Header tối hơn */
            color: white;
        }
        
        .table-custom-header th {
            border-bottom: none;
        }
    </style>
</head>
<body>
    <div class="container mt-5">
        <h3 class="mb-4 text-center" style="color: #2c3e50;">
            <i class="fas fa-list-alt me-2"></i> DANH SÁCH SẢN PHẨM
        </h3>
        
        <div class="sort-bar-container mb-4">
            <div class="d-flex justify-content-between align-items-center mb-3">
                 <h5 class="fw-bold mb-0">Tùy Chọn Sắp Xếp:</h5>
                 <a class="back-link" href="/"><i class="fas fa-arrow-left me-2"></i> Quay lại</a>
            </div>

            <div class="d-flex flex-wrap gap-2">
                <form action="/category1/sort" method="GET">
                    <input type="hidden" name="field" value="id">
                    <button type="submit" class="btn btn-outline-secondary btn-sm">ID</button>
                </form>
                
                <div class="btn-group me-3">
                    <form action="/category1/sort" method="GET">
                        <input type="hidden" name="field" value="name_asc">
                        <button type="submit" class="btn btn-outline-primary btn-sm">Tên (A-Z)</button>
                    </form>
                    <form action="/category1/sort" method="GET">
                        <input type="hidden" name="field" value="name_desc">
                        <button type="submit" class="btn btn-outline-primary btn-sm">Tên (Z-A)</button>
                    </form>
                </div>

                <div class="btn-group">
                    <form action="/category1/sort" method="GET">
                        <input type="hidden" name="field" value="price_asc">
                        <button type="submit" class="btn btn-outline-success btn-sm">
                            Giá Tăng <i class="fas fa-arrow-up ms-1"></i>
                        </button>
                    </form>

                    <form action="/category1/sort" method="GET">
                        <input type="hidden" name="field" value="price_desc">
                        <button type="submit" class="btn btn-outline-danger btn-sm">
                            Giá Giảm <i class="fas fa-arrow-down ms-1"></i>
                        </button>
                    </form>
                </div>
            </div>
        </div>
        <div class="product-table-container">
            <table class="table table-striped table-hover table-responsive-sm align-middle">
                <thead class="table-custom-header">
                    <tr>
                        <th scope="col">ID</th>
                        <th scope="col" class="text-center">ẢNH</th>
                        <th scope="col">TÊN SẢN PHẨM</th>
                        <th scope="col" class="text-end">GIÁ</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${items}">
                        <tr>
                            <td>${item.id}</td>
                            <td class="text-center">
                                <img
                                    src="https://hoanghamobile.com/Uploads/2024/04/24/dien-thoai-di-dong-29.jpg"
                                    alt="${item.name}" class="product-photo">
                            </td>

                            <td class="fw-bold">${item.name}</td>
                            
                            <td class="text-end fw-bold" style="color: #e74c3c;">
                                <fmt:formatNumber value="${item.price}" type="currency" currencySymbol="₫" maxFractionDigits="0"/>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
        </div>
    
    <script
		src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"
		integrity="sha384-YvpcrYf0tY3lHB60NNkmXc5s9fDVZLESaAA55NDzOxhy9GkcIdslK1eN7N6jIeHz"
		crossorigin="anonymous"></script>
</body>
</html>