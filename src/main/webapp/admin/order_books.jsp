<%@page import="com.entity.BookOrder"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.BookOrderImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin: Order Books Page</title>
<%@include file="allCss.jsp"%>
</head>
<body>
	<%@include file="navbar.jsp"%>
	<c:if test="${empty userobj }">
		<c:redirect url="../login.jsp"></c:redirect>
	</c:if>
	<h2 style="text-align: center; color: black;">Hello, Admin</h2>
	<div style="margin-top: 20px;">
		<table
			style="border: 2px solid black; width: 80%; margin: 0 auto; text-align: center; border-collapse: collapse;">
			<thead style="background-color: #3d5b59; color: white;">
				<tr>
					<th>Order ID</th>
					<th>Name</th>
					<th>Email</th>
					<th>Address</th>
					<th>Phone No.</th>
					<th>Book Name</th>
					<th>Author</th>
					<th>Price</th>
					<th>Payment Type</th>

				</tr>
			</thead>
			<tbody>
				<%
				BookOrderImpl dao = new BookOrderImpl(DBConnect.getConnection());
				List<BookOrder> list = dao.getAllBook();
				for (BookOrder b : list) {
				%>

				<tr style="border-bottom: 1px solid #3d5b59;">
					<td><%=b.getOrderId()%></td>
					<td><%=b.getUsername()%></td>
					<td><%=b.getEmail()%></td>
					<td><%=b.getFullAddress()%></td>
					<td><%=b.getPhno()%></td>
					<td><%=b.getBookName()%></td>
					<td><%=b.getAuthor()%></td>
					<td><%=b.getPrice()%></td>
					<td><%=b.getPaymentType()%></td>

				</tr>

				<%
				}
				%>
			</tbody>
		</table>
	</div>
	<div style="margin-top: 131px;"><%@include file="footer.jsp"%></div>
</body>
</html>