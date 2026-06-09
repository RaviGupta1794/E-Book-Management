<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<%@page isELIgnored="false"%>

<div class="container-fluid" style="height: 10px; background-color: #303f9f;"></div>


<div class="container-fluid p-3">
 <div class="row">
  <div class="col-md-3 pd-3 text-success">
  <h3><i class="fa-solid fa-book"></i>Ebooks</h3>
  </div>
 
  <div class="col-md-3">
  <c:if test="${not empty userobj }">
     <a  class="btn btn-success text-white"><i class="fa-solid fa-user"></i>${userobj.name }</a>
     <a  data-bs-toggle="modal" data-bs-target="#exampleModal" class="btn btn-primary"><i class="fa-solid fa-right-from-bracket "></i>Logout</a>
  </c:if>
  <c:if test="${empty userobj}">
   <a href="../login.jsp" class="btn btn-success"><i class="fa-solid fa-right-to-bracket"></i>Login</a>
  <a href="../register.jsp" class="btn btn-primary">Register</a>
  </c:if>
  
  </div>
 </div>
</div>

<!-- Logout modal -->

<!-- Button trigger modal -->

<!-- Modal -->
<div class="modal fade" id="exampleModal" tabindex="-1" aria-labelledby="exampleModalLabel" aria-hidden="true">
  <div class="modal-dialog">
    <div class="modal-content">
      <div class="modal-header">
        <h1 class="modal-title fs-5" id="exampleModalLabel"></h1>
        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
      </div>
      <div class="modal-body">
       <div class="text-center">
        <h4>Do You Want Logout</h4>
        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
        <a href="../logout" type="button" class="btn btn-primary">Logout</a>
       </div>
      </div>
      <div class="modal-footer">
        
      </div>
    </div>
  </div>
</div>

<nav class="navbar navbar-expand-lg navbar-dark bg-custom">
  <div class="container-fluid">
    
    <div class="collapse navbar-collapse" id="navbarSupportedContent">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <li class="nav-item">
          <a class="nav-link active" aria-current="page" href="home.jsp"><i class="fa-solid fa-house"></i>Home</a>
        </li>
       
    </div>
  </div>
</nav>