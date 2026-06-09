<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
	 <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
	  <%@page isELIgnored="false" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit profile Pagee</title>
<%@include file="allComponent/allCss.jsp"%>
</head>
<body style="background-color: #fcf7f7">
	<%@include file="allComponent/navbar.jsp"%>

	
	<div
		style="width: 300px; padding: 20px; border: 2px solid #303f9f; border-radius: 10px; margin: 20px auto;">
		<h2 style="text-align: center; margin-bottom: 20px; color: #303f9f">
			<i class="fa-solid fa-pen-to-square"
				style="margin-right: 10px; color: #303f9f;"></i>Edit Profile
		</h2>
		<c:if test="${not empty succMsg }">
				<h5 class="text-center text-success">${succMsg}</h5>
				<c:remove var="succMsg" scope="session" />
			</c:if>
			<c:if test="${not empty failedMsg }">
				<p class="text-center text-danger">${failedMsg}</p>
				<c:remove var="failedMsg " scope="session" />
			</c:if>

	<form
		style="background-color: white; padding: 30px; border-radius: 10px; box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); width: 100%; max-width: 400px; text-align: center;"
        action="updateprofile"	 method="post" >
        
          <input type="hidden" name="id" value="${userobj.id }">

		<!-- Name Field -->
		<div style="margin-bottom: 15px;">
				<label for="name"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">
					<i class="fas fa-user" style="color: #303f9f; margin-right: 8px;"></i>
					Name:
				</label> <input type="text" id="name" placeholder="Enter your name"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="fname"  value="${userobj.name }">
			</div>
			<!-- Email Field -->
			<div style="margin-bottom: 15px;">
				<label for="email"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">
					<i class="fas fa-envelope"
					style="color: #303f9f; margin-right: 8px;"></i> Email:
				</label> <input type="email" id="email" placeholder="Enter your email"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="email" value="${userobj.email }">
			</div>
			<!-- Phone Number Field -->
			<div style="margin-bottom: 15px;">
				<label for="phone"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">
					<i class="fas fa-phone" style="color: #303f9f; margin-right: 8px;"></i>
					Phone Number:
				</label> <input type="tel" id="phone" placeholder="Enter your phone number"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="phno" value="${userobj.phoneNumber }">
			</div>
			<!-- Password Field -->
			<div style="margin-bottom: 20px;">
				<label for="password"
					style="display: flex; align-items: center; color: #303f9f; margin-bottom: 5px;">
					<i class="fas fa-lock" style="color: #303f9f; margin-right: 8px;"></i>
					Password:
				</label> <input type="password" id="password"
					placeholder="Enter your password"
					style="width: 100%; padding: 10px; border: 2px solid #303f9f; border-radius: 5px; font-size: 16px; outline: none;"
					required="required" name="password">
			</div>
		<!-- Submit Button -->
		<button type="submit"
				style="width: 100%; padding: 12px; background-color: #303f9f; color: white; border: none; border-radius: 5px; font-size: 16px; cursor: pointer; margin-top: 10px;">Update</button>
	</form>
</div>
   <%@include file="allComponent/footer.jsp"%>
</body>
</html>