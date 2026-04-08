<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 4/8/2026
  Time: 11:33 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<html>
<head>
    <title>Danh sách Đơn hàng</title>
</head>
<body style="font-family: Arial, sans-serif; padding: 20px;">

<%-- Lấy dữ liệu từ Session Scope --%>
<h2 style="color: #0056b3;">Xin chào, <c:out value="${sessionScope.loggedUser}"/>!</h2>
<p>Vai trò: <b><c:out value="${sessionScope.role}"/></b></p>
<hr/>

<h3>Danh sách Đơn hàng Mới</h3>
<table border="1" cellpadding="8" cellspacing="0" style="border-collapse: collapse; width: 80%;">
    <tr style="background-color: #f2f2f2;">
        <th>Mã đơn</th>
        <th>Sản phẩm</th>
        <th>Tổng tiền</th>
        <th>Ngày đặt</th>
    </tr>

    <c:forEach var="ord" items="${orderList}">
        <tr>
            <td style="text-align: center;"><c:out value="${ord.id}"/></td>
            <td><c:out value="${ord.productName}"/></td>

                <%-- Format Tiền tệ VNĐ --%>
            <td style="text-align: right;">
                <fmt:formatNumber value="${ord.amount}" type="currency" currencySymbol="VNĐ"/>
            </td>

                <%-- Format Ngày tháng --%>
            <td style="text-align: center;">
                <fmt:formatDate value="${ord.orderDate}" pattern="dd/MM/yyyy"/>
            </td>
        </tr>
    </c:forEach>
</table>

<br/>
<%-- Đọc Counter từ Application Scope --%>
<div style="background-color: #e9ecef; padding: 10px; display: inline-block;">
    Tổng lượt xem đơn hàng toàn hệ thống: <b style="color: red; font-size: 18px;">${applicationScope.totalViewCount}</b>
</div>

<br/><br/>
<a href="<c:url value='/logout'/>">
    <button style="background-color: #dc3545; color: white; padding: 5px 15px; border: none; cursor: pointer;">
        Đăng xuất
    </button>
</a>

</body>
</html>