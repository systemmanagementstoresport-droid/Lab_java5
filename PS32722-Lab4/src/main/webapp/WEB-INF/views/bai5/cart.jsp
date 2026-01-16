<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">

<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/css/bootstrap.min.css"
	rel="stylesheet"
	integrity="sha384-rbsA2VBKQhggwzxH7pPCaAqO46MgnOM80zW1RWuH61DGLwZJEdK2Kadq2F9CUG65"
	crossorigin="anonymous">
<script
	src="https://cdn.jsdelivr.net/npm/bootstrap@5.2.3/dist/js/bootstrap.bundle.min.js"
	integrity="sha384-kenU1KFdBIe4zVF0s0G1M5b4hcpxyD9F7jL+jjXkk+Q2h455rYXK/7HAuoJl+0I4"
	crossorigin="anonymous"></script>
<title>Cart</title>
<style>
@media ( min-width : 1025px) {
	.h-custom {
		height: 100vh !important;
	}
}

.card-registration .select-input.form-control[readonly]:not([disabled])
	{
	font-size: 1rem;
	line-height: 2.15;
	padding-left: .75em;
	padding-right: .75em;
}

.card-registration .select-arrow {
	top: 13px;
}

.bg-grey {
	background-color: #eae8e8;
}

@media ( min-width : 992px) {
	.card-registration-2 .bg-grey {
		border-top-right-radius: 16px;
		border-bottom-right-radius: 16px;
	}
}

@media ( max-width : 991px) {
	.card-registration-2 .bg-grey {
		border-bottom-left-radius: 16px;
		border-bottom-right-radius: 16px;
	}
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
											<h1 class="fw-bold mb-0 text-black">Shopping Cart</h1>
										</div>
										<table class="table">
											<thead>
												<tr>
													<th scope="col">Photo</th>
													<th scope="col">Name</th>
													<th scope="col">Qty</th>
													<th scope="col">Price</th>
													<th scope="col">Total</th>
												</tr>
											</thead>
											<tbody>
												<c:forEach var="cart" items="${cart.items}">
													<tr>

														<td>
															<div class="col-md-2 col-lg-2 col-xl-2">
																<img  src="<c:url value='/static/${cart.image }'/>"
																	class="card-img-top" alt="Laptop" />
															</div>
														</td>
														<td>${cart.name}</td>
														<td><form method="POST"
																action="/cart/update/${cart.id}">
																<input id="form1" min="0" name="qty" value="${cart.qty}"
																	type="number" class="form-control form-control-sm"
																	onblur="this.form.submit()" />
															</form></td>
														<td>${cart.price}</td>
														<td>${cart.price * cart.qty}</td>
														<td>
															<form method="POST" action="/cart/delete/${cart.id}">
																<button type="submit" class=" btn btn-danger">Delete</button>
															</form>
														</td>

													</tr>
												</c:forEach>

											</tbody>
										</table>


										<a href="/cart/clear"><button class="btn btn-success">Clear
												All</button></a>



										<div class="pt-5">
											<h6 class="mb-0">
												<a href="/item/index" class="text-body"><i
													class="fas fa-long-arrow-alt-left me-2"></i>Back to shop</a>
											</h6>
										</div>
									</div>
								</div>
								<div class="col-lg-4 bg-grey">
									<div class="p-5">
										<h3 class="fw-bold mb-5 mt-2 pt-1">Summary</h3>
										<hr class="my-4">



										<h5 class="text-uppercase mb-3">Give code</h5>

										<div class="mb-5">
											<div data-mdb-input-init class="form-outline">
												<input type="text" id="form3Examplea2"
													class="form-control form-control-lg" /> <label
													class="form-label" for="form3Examplea2">Enter your
													code</label>
											</div>
										</div>

										<hr class="my-4">

										<div class="d-flex justify-content-between mb-5">
											<h5 class="text-uppercase">Total price</h5>
											<h5 th:text="">${amount}</h5>
										</div>

										<button type="button" data-mdb-button-init
											data-mdb-ripple-init class="btn btn-dark btn-block btn-lg"
											data-mdb-ripple-color="dark">Submit</button>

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
</html>