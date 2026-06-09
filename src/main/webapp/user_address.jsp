<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<%@include file="allComponent/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<%@include file="allComponent/navbar.jsp"%>
	<div class="container">
		<div class="row p-3">
			<div class="col-md-6 offset-md-3">
				<div class="card">
					<div class="card-body">
						<h3 class="text-center text-success">Your Order Details</h3>
						<form class="row g-3">
							<div class="col-12">
								<label for="inputAddress" class="form-label">Address</label> <input
									type="text" class="form-control" id="inputAddress">
							</div>
							<div class="col-12">
								<label for="inputLandmark" class="form-label">Landmark</label> <input
									type="text" class="form-control" id="inputLandmark">
							</div>
							<div class="col-md-6">
								<label for="inputCity" class="form-label">City</label> <input
									type="text" class="form-control" id="inputCity">
							</div>
							<div class="col-md-4">
								<label for="inputState" class="form-label">State</label> <input
									id="inputState" class="form-control">

							</div>
							<div class="col-md-2">
								<label for="inputPincode" class="form-label">Pincode</label> <input
									type="text" class="form-control" id="inputPincode">
							</div>
							<div class="col-12 text-center">
								<button type="submit" class="btn btn-warning ">Add
									Address</button>

							</div>
						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
	<div style="margin-top: 150px"><%@include
			file="allComponent/footer.jsp"%></div>
</body>
</html>