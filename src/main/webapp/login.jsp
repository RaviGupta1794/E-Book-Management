<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login Page</title>
<%@include file="allComponent/allCss.jsp"%>
</head>
<body>
	<%@include file="allComponent/navbar.jsp"%>

	<!-- Login Form Container -->
	<div
		style="width: 300px; padding: 20px; background-color: white; color: #303f9f; border: 2px solid #303f9f; border-radius: 10px; margin: 150px auto; box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.2);">
		<h2 style="text-align: center; margin-bottom: 20px;">
			<i class="fas fa-sign-in-alt"
				style="margin-right: 10px; color: #303f9f;"></i> Login
		</h2>
		<c:if test="${not empty failedMsg }">
			<h5 class="text-center text-danger">${failedMsg}</h5>
			<c:remove var="failedMsg" scope="session" />
		</c:if>
		<c:if test="${not empty succMsg }">
			<h5 class="text-center text-success">${succMsg}</h5>
			<c:remove var="succMsg" scope="session" />
		</c:if>
		<!-- <c:if test="${not empty userobj}">
         <h5 class="text-center text-danger">${userobj}</h5>
         <c:remove var="failedMsg" scope="session"/>
        </c:if> -->
		<form action="login" method="post">
			<!-- Email Field -->
			<label for="email"
				style="display: block; margin-bottom: 8px; color: #303f9f;">Email:</label>
			<input type="email" id="email" name="email" required="required"
				style="width: 100%; padding: 8px; margin-bottom: 15px; border: 1px solid #ccc; border-radius: 5px; font-size: 14px;">

			<!-- Password Field -->
			<label for="password"
				style="display: block; margin-bottom: 8px; color: #303f9f;">Password:</label>
			<input type="password" id="password" name="password"
				required="required"
				style="width: 100%; padding: 8px; margin-bottom: 15px; border: 1px solid #ccc; border-radius: 5px; font-size: 14px;">
			<!-- Submit Button -->
			<input type="submit" value="Login"
				style="width: 100%; padding: 10px; background-color: #303f9f; color: white; border: none; border-radius: 5px; cursor: pointer; font-size: 16px;">
		</form>
		<!-- Create Account Link -->
		<div style="text-align: center; margin-top: 20px;">
			<p style="font-size: 14px; color: #303f9f;">
				Don't have an account? <a href="register.jsp"
					style="color: #303f9f; text-decoration: none;">Create Account</a>
			</p>
		</div>
	</div>
	<%@include file="allComponent/footer.jsp"%>

</body>
</html>