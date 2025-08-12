<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head><title>Admin Panel</title></head>
<body>
  <h1>Admin Panel</h1>
  <p>Only accessible to users with ROLE_ADMIN.</p>
  <p><a href="${pageContext.request.contextPath}/books">Back to books</a></p>
</body>
</html>
