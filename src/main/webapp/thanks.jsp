<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Thanks</title>
  <link rel="stylesheet" href="css/main.css">
</head>
<body>
  <h2>Thanks for joining our email list!</h2>

  <!-- Hiển thị user hiện tại từ session -->
  <p><b>Email:</b> ${sessionScope.user.email}</p>
  <p><b>First Name:</b> ${sessionScope.user.firstName}</p>
  <p><b>Last Name:</b> ${sessionScope.user.lastName}</p>

  <hr>

  <!-- currentDate từ request -->
  <p><b>Today:</b> ${requestScope.currentDate}</p>

  <!-- Hai user đầu tiên trong danh sách sessionScope.users -->
  <c:if test="${not empty sessionScope.users}">
    <p><b>First two users:</b></p>
    <ol>
      <c:forEach items="${sessionScope.users}" var="u" begin="0" end="1">
        <li>${u.firstName} ${u.lastName} — ${u.email}</li>
      </c:forEach>
    </ol>
  </c:if>

  <!-- context init-param -->
  <p><b>Customer service:</b> ${initParam.custServEmail}</p>

  <p><a href="index.jsp">Return</a></p>
</body>
</html>
