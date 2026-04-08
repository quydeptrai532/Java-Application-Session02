<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 4/8/2026
  Time: 11:53 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<html>
<body style="font-family: Arial; padding: 20px;">
<h2>Đăng nhập HR Portal</h2>
<p style="color:red;"><c:out value="${error}"/></p>
<form action="<c:url value='/login'/>" method="post">
  User: <input name="username" value="hr_manager"/><br/><br/>
  Pass: <input name="password" type="password" value="hr123"/><br/><br/>
  <button type="submit">Đăng nhập</button>
</form>
</body>
</html>