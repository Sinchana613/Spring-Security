<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="sec" uri="http://www.springframework.org/security/tags" %>
<html>
<head><title>Books</title></head>
<body>
  <h1>Available Books</h1>
  <ul>
    <c:forEach var="b" items="${books}">
      <li>${b}</li>
    </c:forEach>
  </ul>

  <p>
    <sec:authorize access="isAuthenticated()">
      Logged in as: <sec:authentication property="name" /> |
      <a href="${pageContext.request.contextPath}/perform_logout">Logout</a>
    </sec:authorize>

    <sec:authorize access="!isAuthenticated()">
      <a href="${pageContext.request.contextPath}/login">Login</a>
    </sec:authorize>
  </p>

  <sec:authorize access="hasRole('ADMIN')">
    <p><a href="${pageContext.request.contextPath}/admin">Admin Panel</a></p>
  </sec:authorize>

  <p><a href="${pageContext.request.contextPath}/">Home</a></p>
</body>
</html>
