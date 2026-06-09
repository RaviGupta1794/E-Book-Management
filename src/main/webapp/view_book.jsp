<%@page import="com.entity.Book"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.BookDaoImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Book</title>
<%@include file="allComponent/allCss.jsp"%>
</head>
<body style="background-color: #f0f1f2;">
	<%@include file="allComponent/navbar.jsp"%>
	<%
	 int bid=Integer.parseInt(request.getParameter("bid"));
	BookDaoImpl bookDaoImpl=new BookDaoImpl(DBConnect.getConnection());
	Book book=bookDaoImpl.getBookById(bid);
	
	%>
	<div class="container p-3">
		<div class="row p-5">
			<div class="col-md-6 text-center p-5 border bg-white">
				<img alt="" src="book/<%=book.getPhoto() %>" style="height: 150px; width: 100px;"><br>
				<h4 class="mt-3">Book Name : <span class="text-success"><%=book.getBookName() %></span></h4>
				<h4>Author Name :<span class="text-success"><%=book.getAuthor() %></span></h4>
				<h4>categories: <span class="text-success"><%=book.getBookCategory() %></span></h4>
			</div>

			<div class="col-md-6 text-center p-5 border bg-white">
				<h2><%=book.getBookName()%></h2>
				
				<%
				 if("Old".equals(book.getBookCategory())){%>
				     <h5 class="text-primary">Contact To Seller</h5>
					 <h5 class="text-primary"><i class="far fa-envelope"></i>EMail:<%=book.getUserEmail() %></h5>
				 <%}
				%>
				<div class="row">
					<div class="col-md-4 text-danger text-center">
						<i class="fa-solid fa-money-bill-wave fa-2x"></i>
						<p>Cash On Delivery</p>
					</div>
					<div class="col-md-4 text-danger text-center">
						<i class="fa-solid fa-arrow-rotate-left fa-2x"></i>
						<p>Return Available</p>
					</div>
					<div class="col-md-4 text-danger text-center">
						<i class="fa-solid fa-truck fa-2x"></i>
						<p>Free Shipping</p>
					</div>


                <%if("Old".equals(book.getBookCategory())) {%>
                	<div class="text-center p-3">
				<a href="index.jsp" class="btn btn-success"><i class="fas fa-cart-plus"> </i>Continue Shopping</a>
				<a href="" class="btn btn-danger"><i class="fa-solid fa-indian-rupee-sign"></i> Price</a>
				</div>
                	
               <% }
               else{%>
               <div class="text-center p-3">
				<a href="" class="btn btn-primary"><i class="fas fa-cart-plus"> </i>Add To Cart</a>
				<a href="" class="btn btn-danger"><i class="fa-solid fa-indian-rupee-sign"></i> Price</a>
				</div>
             <%  }%> 
				</div>
				
			</div>
		</div>
	</div>

</body>
</html>