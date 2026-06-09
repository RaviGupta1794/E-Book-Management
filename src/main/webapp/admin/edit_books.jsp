<%@page import="com.entity.Book"%>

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
<title>Admin:Edit Books</title>
<%@include file="allCss.jsp"%>
</head>
<body>
	<%@include file="navbar.jsp"%>

	<h2 style="text-align: center; color: black;">Hello, Admin</h2>
	<div
		style="width: 300px; padding: 20px; border: 2px solid #303f9f; border-radius: 10px; margin: 20px auto;">
		<h2 style="text-align: center; margin-bottom: 20px; color: #303f9f">
			<i class="fa-solid fa-book-open"
				style="margin-right: 10px; color: #303f9f;"></i> Edit Books
		</h2>
		<%
		int id = Integer.parseInt(request.getParameter("id"));
		BookDaoImpl daoImpl = new BookDaoImpl(DBConnect.getConnection());

		Book book = daoImpl.getBookById(id);
		%>

		<form
			style="background-color: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); width: 100%; max-width: 400px; text-align: center;"
			action="../edit_books"  method="post">
			<input type="hidden" name="bid" value="<%=book.getBookId()%>">

			<!-- Name Field -->
			<div style="margin-bottom: 15px;">
				<label for="name"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">

					Book Name*: </label> <input type="text" id="name"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="bname" value="<%=book.getBookName()%>">
			</div>

			<!-- Email Field -->
			<div style="margin-bottom: 15px;">
				<label for="name"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">

					Author Name*: </label> <input type="text" id="name"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="author" value="<%=book.getAuthor()%>">
			</div>

			<div style="margin-bottom: 15px;">
				<label for="name"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">

					Price*: </label> <input type="text" id="name"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="price" value="<%=book.getPrice()%>">
			</div>



			<div style="margin-bottom: 15px;">
				<label for="name"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">

					Book Status: </label> <select type="text" id="name"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="status">
					<%
					if ("Active".equals(book.getStatus())) {
					%>
					<option value="Active">Active</option>
                     <option value="inactive">Inactive</option>
					<%
					} else {
					%>

					<option value="Active">Active</option>
					<option value="inactive">Inactive</option>
					
					
					<%
					}
					%>



				</select>
			</div>


			<!-- Submit Button -->
			<button type="submit"
				style="width: 100%; padding: 12px; background-color: #303f9f; color: white; border: none; border-radius: 5px; font-size: 16px; cursor: pointer; margin-top: 10px;">Update</button>
		</form>
	</div>
	<div style="margin-top: 100px"><%@include file="footer.jsp"%></div>
</body>
</html>