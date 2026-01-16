<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"></script>

<title>Giỏ Hàng</title>

<style>
/* giữ nguyên CSS gốc của bạn */
@media ( min-width : 1025px) {
	.h-custom {
		height: 100vh !important;
	}
}
.qty-box {
    display: flex;
    align-items: center;
    border: 1px solid #ddd;
    border-radius: 6px;
    overflow: hidden;
    width: 110px;
}

.qty-box button {
    width: 32px;
    height: 32px;
    border: none;
    background: #f5f5f5;
    font-size: 20px;
    cursor: pointer;
    transition: 0.2s;
}

.qty-box button:hover {
    background: #e0e0e0;
}

.qty-box .qty-input {
    width: 46px;
    text-align: center;
    border: none;
    font-size: 15px;
    outline: none;
}
</style>
</head>
<body>

	<section class="h-100 h-custom" style="background-color: #d2c9ff;">
		<div class="container py-5 h-100">
			<div
				class="row d-flex justify-content-center align-items-center h-100">
				<div class="col-12">
					<div class="card card-registration card-registration-2"
						style="border-radius: 15px;">
						<div class="card-body p-0">
							<div class="row g-0">
								<div class="col-lg-8">
									<div class="p-5">
										<div
											class="d-flex justify-content-between align-items-center mb-5">
											<h1 class="fw-bold mb-0 text-black">Giỏ Hàng Của Bạn</h1>
										</div>

										<table class="table">
											<thead>
												<tr>
													<th scope="col">Hình ảnh</th>
													<th scope="col">Tên sản phẩm</th>
													<th scope="col">Số lượng</th>
													<th scope="col">Giá</th>
													<th scope="col">Tổng</th>
												</tr>
											</thead>

											<tbody>
												<c:forEach var="cart" items="${cart.items}">
													<tr>

														<td>
															<div class="col-md-2 col-lg-2 col-xl-2">
																<img src="<c:url value='/static/${cart.image}'/>"
																	class="card-img-top" alt="Image" />
															</div>
														</td>

														<td>${cart.name}</td>

														<td>
															<form method="POST" action="/cart/update/${cart.id}">
																<div class="qty-box">
																	<button type="button" onclick="changeQty(this, -1)">−</button>

																	<input min="1" name="qty" value="${cart.qty}"
																		type="number" class="qty-input"
																		onchange="this.form.submit()" />

																	<button type="button" onclick="changeQty(this, 1)">+</button>
																</div>
															</form>
														</td>

														<td>${cart.price}₫</td>
														<td>${cart.price * cart.qty}₫</td>

														<td>
															<form method="POST" action="/cart/delete/${cart.id}">
																<button type="submit" class="btn btn-danger">Xóa</button>
															</form>
														</td>

													</tr>
												</c:forEach>

											</tbody>
										</table>

										<a href="/cart/clear">
											<button class="btn btn-success">Xóa Tất Cả</button>
										</a>

										<div class="pt-5">
											<h6 class="mb-0">
												<a href="/item/index" class="text-body">← Quay lại cửa hàng</a>
											</h6>
										</div>

									</div>
								</div>

								<div class="col-lg-4 bg-grey">
									<div class="p-5">
										<h3 class="fw-bold mb-5 mt-2 pt-1">Tóm Tắt Đơn Hàng</h3>
										<hr class="my-4">

										<h5 class="text-uppercase mb-3">Mã giảm giá</h5>

										<div class="mb-5">
											<div class="form-outline">
												<input type="text" id="form3Examplea2"
													class="form-control form-control-lg" />
												<label class="form-label">Nhập mã của bạn</label>
											</div>
										</div>

										<hr class="my-4">

										<div class="d-flex justify-content-between mb-5">
											<h5 class="text-uppercase">Tổng tiền</h5>
											<h5>${amount}₫</h5>
										</div>

										<button type="button" class="btn btn-dark btn-block btn-lg">
											Thanh toán
										</button>

									</div>
								</div>

							</div>
						</div>

					</div>
				</div>
			</div>
		</div>
	</section>

</body>

<script>
function changeQty(btn, amount) {
    const input = btn.parentNode.querySelector('.qty-input');
    let value = parseInt(input.value) || 1;

    value += amount;

    if (value < 1) {
        value = 1; 
        return; 
    }
    if(value>2){
    	alert("Vuot qua so luong cho phep, ban chi duoc mua toi da 2 san pham")
    	return;
    }

    input.value = value;
    input.form.submit();
}
</script>

</html>
