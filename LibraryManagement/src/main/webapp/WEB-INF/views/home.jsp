<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head><title>Login</title></head>
<body>
  <h1>Login</h1>

  <c:if test="${not empty param.error}">
      <div style="color:red">Login failed — check username/password</div>
  </c:if>

  <form action="${pageContext.request.contextPath}/perform_login" method="post">
      <label>Username: <input type="text" name="username" /></label><br/>
      <label>Password: <input type="password" name="password" /></label><br/>
      <input type="submit" value="Login" />
  </form>

  <p><a href="${pageContext.request.contextPath}/">Back to home</a></p>
</body>
</html>
