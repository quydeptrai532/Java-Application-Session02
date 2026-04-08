<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 4/8/2026
  Time: 11:54 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<html>
<body style="font-family: Arial; padding: 20px;">
<h2>Cổng thông tin Nhân sự</h2>
<p>Người dùng: <b>${sessionScope.loggedUser}</b> | Quyền: <b>${sessionScope.role}</b></p>

<table border="1" cellpadding="8" cellspacing="0" width="60%">
    <tr style="background: #343a40; color: white;">
        <th>Mã NV</th>
        <th>Họ Tên</th>
        <th>Phòng ban</th>
        <th>Mức lương</th>
    </tr>
    <c:forEach var="emp" items="${empList}">
        <tr>
            <td align="center">${emp.id}</td>
            <td><c:out value="${emp.name}"/></td>
            <td align="center">${emp.department}</td>
            <td align="right">
                    <%-- KIỂM TRA ROLE ĐỂ HIỂN THỊ LƯƠNG --%>
                <c:choose>
                    <c:when test="${sessionScope.role == 'Manager'}">
                        <fmt:formatNumber value="${emp.salary}" type="currency" currencySymbol="VNĐ"/>
                    </c:when>
                    <c:otherwise>
                        <span style="color: red; font-weight: bold;">*** Bảo mật ***</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
</table>
<br/>
<a href="<c:url value='/test-error'/>"><button style="background: orange;">Test Lỗi 500</button></a>
<a href="<c:url value='/logout'/>"><button>Đăng xuất</button></a>
</body>
</html>