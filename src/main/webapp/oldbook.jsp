<%@page import="com.entity.User"%>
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
<title>Old Book</title>
<%@include file="allComponent/allCss.jsp"%>
</head>
<body>
	<%@include file="allComponent/navbar.jsp"%>
	<c:if test="${empty userobj }">
	<c:redirect url="../login.jsp"></c:redirect>
	</c:if>

	<h2 style="text-align: center; color: black;">Old Books</h2>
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
					
					<th>Book Name</th>
					<th>Author Name</th>
					<th>Price</th>
					<th>Book Categories</th>
					<th>Action</th>
				</tr>
			</thead>
			<tbody>

				<%
				User user=(User) session.getAttribute("userobj");
				String email=user.getEmail();
				BookDaoImpl dao = new BookDaoImpl(DBConnect.getConnection());
				List<Book> list = dao.getBookByOld(email, "Old");
				for (Book b : list) {
				%>

				<tr style="border-bottom: 1px solid #303f9f;">
					
					<td><%=b.getBookName()%></td>
					<td><%=b.getAuthor()%></td>
					<td><%=b.getPrice()%></td>
					<td><%=b.getBookCategory()%></td>
					

					<td> <a href="deleteOldBook?em=<%=email %>&&id=<%=b.getBookId() %>"
						class="btn btn-sm btn-danger"><i class="fa-solid fa-trash"></i> Delete</a></td>
				</tr>
				<%
				}
				%>
			</tbody>
		</table>
	</div>
	<div style="margin-top: 500px"><%@include file="allComponent/footer.jsp"%></div>
</body>
</html>