<%@ page pageEncoding="utf-8"%>
<%@ taglib uri="http://java.sun.com/jstl/core_rt" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Báo Cáo Tồn Kho Theo Danh Mục</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
        rel="stylesheet" crossorigin="anonymous">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css"
        rel="stylesheet">

    <style>
        body {
            background-color: #f0f2f5;
            font-family: 'Roboto', sans-serif;
            padding-top: 30px;
        }
        .report-container {
            max-width: 900px;
            margin: 0 auto;
            background: #ffffff;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0, 0, 0, 0.08);
            padding: 30px;
        }
        h3 {
            color: #1f305e;
            font-weight: 700;
            margin-bottom: 30px;
            border-bottom: 3px solid #007bff;
            display: inline-block;
            padding-bottom: 5px;
        }
        /* Bảng */
        .table-report thead th {
            background-color: #007bff; /* Primary Blue */
            color: white;
            font-weight: 600;
            text-transform: uppercase;
        }
        .table-report tbody td {
            vertical-align: middle;
        }
        .table-report tr:hover {
            background-color: #e3f2fd; /* Light blue hover */
        }

        /* Định dạng số tiền */
        .currency-col {
            color: #dc3545; /* Đỏ - Cảnh báo, nổi bật */
            font-weight: 700;
            font-size: 1.05rem;
        }

        /* Định dạng số lượng */
        .count-col {
            font-weight: 600;
            color: #198754; /* Xanh lá */
        }
        
        /* Nút quay lại */
        .btn-back {
            font-weight: 600;
            padding: 10px 25px;
            border-radius: 8px;
            transition: transform 0.2s;
        }
        .btn-back:hover {
             transform: translateY(-2px);
        }
    </style>
</head>

<body>
    <div class="report-container">
        <h3 class="text-center">
            <i class="fas fa-chart-pie me-2"></i> BÁO CÁO TỒN KHO THEO DANH MỤC
        </h3>

        <div class="table-responsive mb-4">
            <table class="table table-bordered table-striped table-hover table-report">
                <thead class="table-dark">
                    <tr>
                        <th scope="col" width="50%">Danh Mục Hàng</th>
                        <th scope="col" width="30%" class="text-end">Tổng Giá Trị Tồn Kho</th>
                        <th scope="col" width="20%" class="text-center">Số Lượng Sản Phẩm</th>
                    </tr>
                </thead>
                <tbody>
                    <c:set var="totalSum" value="${0}" />
                    <c:set var="totalCount" value="${0}" />
                    
                    <c:forEach var="item" items="${items}">
                        <tr>
                            <td>
                                <i class="fas fa-tag text-secondary me-2"></i> ${item.group.name}
                            </td>
                            <td class="text-end currency-col">
                                <fmt:formatNumber value="${item.sum}" pattern="#,##0" /> VNĐ
                            </td>
                            <td class="text-center count-col">
                                <fmt:formatNumber value="${item.count}" pattern="#,##0" />
                            </td>
                        </tr>
                        <c:set var="totalSum" value="${totalSum + item.sum}" />
                        <c:set var="totalCount" value="${totalCount + item.count}" />
                    </c:forEach>
                    
                    <tr>
                        <th class="fw-bold fs-5">TỔNG CỘNG</th>
                        <th class="text-end currency-col fs-5">
                            <fmt:formatNumber value="${totalSum}" pattern="#,##0" /> VNĐ
                        </th>
                        <th class="text-center count-col fs-5">
                            <fmt:formatNumber value="${totalCount}" pattern="#,##0" />
                        </th>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="text-center">
            <a class="btn btn-primary btn-back" href="/">
                <i class="fas fa-arrow-left me-2"></i> Quay Lại Trang Chủ
            </a>
        </div>
    </div>
    
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js" crossorigin="anonymous"></script>
</body>
</html>