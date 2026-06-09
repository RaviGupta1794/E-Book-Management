<%@page import="com.entity.User"%>
<%@page import="com.entity.Book"%>
<%@page import="com.db.DBConnect"%>

<%@page import="java.util.List"%>
<%@page import="com.dao.BookDaoImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Recent Book</title>
<%@include file="allComponent/allCss.jsp"%>
<style type="text/css">
.crd-ho:hover {
	background-color: #fcf7f7;
}
</style>
</head>
<body>

	<%
	User user = (User) session.getAttribute("userobj");
	%>
	<%@include file="allComponent/navbar.jsp"%>
	<div class="container-fluid">
		<div class="row p-3">

			<%
			String ch = request.getParameter("ch");
			BookDaoImpl daoImpl2 = new BookDaoImpl(DBConnect.getConnection());
			List<Book> list2 = daoImpl2.getBySearch(ch);
			for (Book book : list2) {
			%>
			<div class="col-md-3">
				<div class="card crd-ho mt-2">
					<div class="card-body text-center">
						<img alt="" src="book/<%=book.getPhoto()%>"
							style="width: 100px; height: 140px;"img-thumblin"">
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
								<%
								} else {
								%>
								<a href="cart?bid=<%=book.getBookId()%>&&uid=<%=user.getId()%>"
									class="btn btn-danger btn-sm text white"><i
									class="fa-solid fa-cart-shopping"></i>Add to cart</a>
								<%
								}
								%>


								<a href="view_book.jsp?bid=<%=book.getBookId()%>"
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
	</div>


</body>
</html>