<%@page import="com.entity.Book"%>
<%@page import="java.util.List"%>
<%@page import="com.db.DBConnect"%>
<%@page import="com.dao.BookDaoImpl"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin:All Books</title>
<%@include file="allCss.jsp"%>
</head>
<body>
	<%@include file="navbar.jsp"%>
	<c:if test="${empty userobj }">
	<c:redirect url="../login.jsp"></c:redirect>
	</c:if>

	<h2 style="text-align: center; color: black;">Hello, Admin</h2>
	<c:if test="${not empty succMsg }">
		<p class="text-center text-success">${succMsg}</p>
		<c:remove var="succMsg " scope="session" />
	</c:if>
	<c:if test="${not empty failedMsg }">
		<p class="text-center text-danger">${failedMsg}</p>
		<c:remove var="failedMsg " scope="session" />
	</c:if>
	<div style="margin-top: 20px;">
		<table
			style="border: 2px solid black; width: 80%; margin: 0 auto; text-align: center; border-collapse: collapse;">
			<thead style="background-color: #3d5b59; color: white;">
				<tr>
					<th>Id</th>
					<th>Image</th>
					<th>Book Name</th>
					<th>Author Name</th>
					<th>Price</th>
					<th>Book Categories</th>
					<th>Status</th>
					<th>Action</th>
				</tr>
			</thead>
			<tbody>

				<%
				BookDaoImpl dao = new BookDaoImpl(DBConnect.getConnection());
				List<Book> list = dao.getAllBooks();
				for (Book b : list) {
				%>

				<tr style="border-bottom: 1px solid #303f9f;">
					<td><%=b.getBookId()%></td>
					<td><img src="../book/<%=b.getPhoto()%>"
						style="width: 50px; height: 50px;"></td>
					<td><%=b.getBookName()%></td>
					<td><%=b.getAuthor()%></td>
					<td><%=b.getPrice()%></td>
					<td><%=b.getBookCategory()%></td>
					<td><%=b.getStatus()%></td>

					<td><a href="edit_books.jsp?id=<%=b.getBookId()%>"
						class="btn btn-sm btn-primary"><i class="fa-solid fa-pen-to-square"></i> Edit</a> <a href="../delete?id=<%=b.getBookId() %>"
						class="btn btn-sm btn-danger"><i class="fa-solid fa-trash"></i> Delete</a></td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
	</div>
	<div style="margin-top: 100px"><%@include file="footer.jsp"%></div>
</body>
</html>