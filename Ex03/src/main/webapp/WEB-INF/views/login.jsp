<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 4/8/2026
  Time: 11:33 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <title>Đăng nhập Hệ thống</title>
</head>
<body style="font-family: Arial, sans-serif; padding: 20px;">

<h2>Đăng nhập Hệ thống Đơn hàng</h2>

<%-- Lấy lỗi từ Request Scope --%>
<c:if test="${not empty error}">
    <p style="color: red; font-weight: bold;"><c:out value="${error}"/></p>
</c:if>

<form action="<c:url value='/login'/>" method="post">
    <label>Tài khoản:</label><br/>
    <input type="text" name="username" required /><br/><br/>

    <label>Mật khẩu:</label><br/>
    <input type="password" name="password" required /><br/><br/>

    <button type="submit" style="padding: 5px 15px;">Đăng nhập</button>
</form>

</body>
</html>