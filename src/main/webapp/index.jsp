<%@page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Email List</title>
  <link rel="stylesheet" href="css/main.css">
</head>
<body>
  <h2>Join our email list</h2>

  <!-- Hiển thị lại dữ liệu từ session -->
  <c:if test="${not empty sessionScope.user}">
    <p><b>Welcome back:</b>
      ${sessionScope.user.firstName} ${sessionScope.user.lastName}
      (${sessionScope.user.email})
    </p>
  </c:if>

  <form action="emailList" method="post">
    <label>First Name:</label>
    <input name="firstName" value="${sessionScope.user.firstName}"><br>

    <label>Last Name:</label>
    <input name="lastName" value="${sessionScope.user.lastName}"><br>

    <label>Email:</label>
    <input type="email" name="email" value="${sessionScope.user.email}"><br>

    <input type="submit" value="Join">
  </form>
</body>
</html>
