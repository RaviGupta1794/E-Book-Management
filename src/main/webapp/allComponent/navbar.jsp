
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<div class="container-fluid"
	style="height: 10px; background-color: #303f9f;"></div>


<div class="container-fluid p-3">
	<div class="row">
		<div class="col-md-3 pd-3 text-success">
			<h3>
				<i class="fa-solid fa-book"></i>Ebooks
			</h3>
		</div>
		<div class="col-md-6">
			<form class="d-flex" role="search" action="search.jsp" method="post">
				<input class="form-control me-2" type="search" placeholder="Search"
					aria-label="Search" name="ch">
				<button class="btn btn-outline-primary" type="submit">Search</button>
			</form>
		</div>
		<c:if test="${not empty userobj }">
			<div class="col-md-3">
			    
			    <a href="checkout.jsp"><i class="fa-solid fa-cart-shopping fa-2x"></i></a>
				<a href="login.jsp" class="btn btn-success"><i class="fa-regular fa-user"></i>${userobj.name}</a>
				 
				<a	href="logout" class="btn btn-primary"><i class="fa-solid fa-right-from-bracket"></i>Logout</a>
			</div>
		</c:if>

		<c:if test="${empty userobj }">

			<div class="col-md-3">
				<a href="login.jsp" class="btn btn-success">Login</a> <a
					href="register.jsp" class="btn btn-primary">Register</a>
			</div>
		</c:if>
	</div>
</div>


<nav class="navbar navbar-expand-lg navbar-dark bg-custom">
	<div class="container-fluid">

		<div class="collapse navbar-collapse" id="navbarSupportedContent">
			<ul class="navbar-nav me-auto mb-2 mb-lg-0">
				<li class="nav-item"><a class="nav-link active"
					href="index.jsp" aria-current="page" href="#"><i
						class="fa-solid fa-house"></i>Home</a></li>
				<li class="nav-item"><a class="nav-link active"
					href="allnew.jsp"><i class="fa-solid fa-book-open"></i>New Book</a>
				</li>
				<li class="nav-item"><a class="nav-link active"
					href="allrecent.jsp" aria-disabled="true"><i
						class="fa-solid fa-book-open"></i>Recent Book</a></li>
				<li class="nav-item"><a class="nav-link active"
					href="allold.jsp" aria-disabled="true"><i
						class="fa-solid fa-book-open"></i>Old Book</a></li>
			</ul>
			<form class="form-inline my-2 my-lg-0">
				<a href="setting.jsp" class="btn btn-light my-2 my-sm-0" type="submit">
					<i class="fa-solid fa-gear"></i>Setting
				</a>
				<a href="helpline.jsp" class="btn btn-light my-2 my-sm-0" type="submit">
					<i class="fa-solid fa-phone"></i>Contact Us
				</a>
			</form>
		</div>
	</div>
</nav>