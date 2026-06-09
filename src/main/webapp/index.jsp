<%@page import="com.entity.User"%>
<%@page import="com.entity.Book"%>
<%@page import="java.util.List"%>
<%@page import="com.dao.BookDaoImpl"%>
<%@page import="com.db.DBConnect"%>
<%@page import="java.sql.Connection"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin:home</title>
<%@include file="allComponent/allCss.jsp"%>
<style type="text/css">
.back-img {
	background: url("img/book1.jpg");
	height: 60vh;
	width: 100%;
	background-repeat: no-repeat;
	background-size: cover;
}

.crd-ho:hover {
	background-color: #fcf7f7;
}
</style>
</head>
<body style="background-color: #fcf7f7">
	
	<%
	User user = (User) session.getAttribute("userobj");
	%>
	<%@include file="allComponent/navbar.jsp"%>
	

	<div class="container-fluid back-img">
		<h2 class="text-center text-danger">EBook Management System</h2>
	</div>

	
	<!-- Start of recent book -->
	<div class="container">
		<h3 class="text-center">Recent Book</h3>
		<div class="row">
			<%
			BookDaoImpl daoImpl2 = new BookDaoImpl(DBConnect.getConnection());
			List<Book> list2 = daoImpl2.getRecentBook();
			for (Book book : list2) {
			%>
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/<%=book.getPhoto()%>"
							style="width: 130px; height: 170px;"img-thumblin"">
						<p><%=book.getBookName()%></p>
						<p><%=book.getAuthor()%></p>
						<p>
							<%
							if (book.getBookCategory().equals("Old")) {
							%>

							Categories:
							<%=book.getBookCategory()%></p>
						<div class="row">
                             
							<div class="text-center mt-1">
							
								<a href="view_book.jsp?bid=<%=book.getBookId()%>"
									class="btn btn-success btn-sm text white">View Details</a> <a
									href="" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-indian-rupee-sign"></i><%=book.getPrice()%></a>
							</div>
						</div>

						<%
						} else {
						%>
						Categories:
						<%=book.getBookCategory()%></p>
						<div class="row">
                           
							<div class="text-center mt-1">
							 <%
								if (user == null) {
								%>
								<a href="login.jsp" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-cart-shopping"></i>Add to cart</a>
								<%}else{%>
									<a href="cart?bid=<%=book.getBookId()%>&&uid=<%=user.getId() %>" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-cart-shopping"></i>Add to cart</a>
								<%}
								%>
								 <a
									href="view_book.jsp?bid=<%=book.getBookId()%>"
									class="btn btn-success btn-sm text white">View Details</a> <a
									href="" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-indian-rupee-sign"></i><%=book.getPrice()%></a>
							</div>
						</div>

						<%
						}
						%>


					</div>
				</div>
			</div>

			<%
			}
			%>

		</div>
		<div class="text-center mt-1">
			<a href="allrecent.jsp" class="btn btn-danger btn-sm text white">View
				All</a>
		</div>
	</div>
	<!-- end of recent book -->
	<!-- Start of New book -->
	<div class="container">
		<h3 class="text-center">New Book</h3>
		<div class="row">


			<%
			BookDaoImpl daoImpl = new BookDaoImpl(DBConnect.getConnection());
			List<Book> list1 = daoImpl.getNewBook();
			for (Book b : list1) {
			%>
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b.getPhoto()%>"
							style="width: 130px; height: 170px;"img-thumblin"">
						<p><%=b.getBookName()%></p>
						<p><%=b.getAuthor()%></p>
						<p>
							Categories:<%=b.getBookCategory()%></p>
						<div class="row">

							<div class="text-center mt-1">
								<%
								if (user == null) {
								%>
								<a href="login.jsp" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-cart-shopping"></i>Add to cart</a>
								<%}else{%>
									<a href="cart?bid=<%=b.getBookId()%>&&uid=<%=user.getId() %>" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-cart-shopping"></i>Add to cart</a>
								<%}%>
								


								<a href="view_book.jsp?bid=<%=b.getBookId()%>"
									class="btn btn-success btn-sm text white">View Details</a> <a
									href="" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-indian-rupee-sign"></i><%=b.getPrice()%></a>
							</div>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			%>

		</div>




		<div class="text-center mt-1">
			<a href="allnew.jsp" class="btn btn-danger btn-sm text white">View
				All</a>
		</div>
	</div>
	<!-- end of new book -->
	<!-- Start of old book book -->
	<div class="container">
		<h3 class="text-center">Old Book</h3>
		<div class="row">
			<%
			BookDaoImpl daoImp3 = new BookDaoImpl(DBConnect.getConnection());
			List<Book> list3 = daoImp3.getOldBook();
			for (Book b3 : list3) {
			%>
			<div class="col-md-3">
				<div class="card crd-ho">
					<div class="card-body text-center">
						<img alt="" src="book/<%=b3.getPhoto()%>"
							style="width: 130px; height: 170px;"img-thumblin"">
						<p><%=b3.getBookName()%></p>
						<p><%=b3.getAuthor()%></p>
						<p>
							Categories:<%=b3.getBookCategory()%></p>
						<div class="row">
							<div class="text-center mt-1">
								<a href="view_book.jsp?bid=<%=b3.getBookId()%>"
									class="btn btn-success btn-sm text white">View Details</a> <a
									href="" class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-indian-rupee-sign"></i><%=b3.getPrice()%></a>
							</div>
						</div>
					</div>
				</div>
			</div>
			<%
			}
			%>

		</div>

		<div class="text-center mt-1">
			<a href="allold.jsp" class="btn btn-danger btn-sm text white">View
				All</a>
		</div>
	</div>
	<!-- end of old book -->
	<%@include file="allComponent/footer.jsp"%>
</body>
</html>