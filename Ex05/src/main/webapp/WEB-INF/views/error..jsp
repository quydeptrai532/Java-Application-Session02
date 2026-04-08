<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 4/8/2026
  Time: 11:54 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<body style="font-family: Arial; padding: 50px; text-align: center; background: #f8d7da;">
<h1 style="color: #721c24;">Ôi hỏng! Đã có lỗi xảy ra 😭</h1>
<p style="font-size: 18px;"><b>Chi tiết lỗi:</b> <c:out value="${errorMessage}"/></p>
<br/>
<a href="<c:url value='/'/>"><button style="padding: 10px 20px;">Quay về Trang chủ</button></a>
</body>
</html>