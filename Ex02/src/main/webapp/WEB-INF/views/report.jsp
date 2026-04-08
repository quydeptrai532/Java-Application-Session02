<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 4/8/2026
  Time: 11:24 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<html>
<head>
    <%-- Đã thay HTML comment bằng JSP comment, F12 sẽ không thấy --%>
    <title>Báo cáo điểm</title>
</head>
<body style="font-family: Arial, sans-serif; padding: 20px;">

<%-- Dùng EL lấy dữ liệu Model --%>
<h2 style="color: #333;"><c:out value="${reportTitle}"/></h2>

<table border="1" cellpadding="8" cellspacing="0" style="border-collapse: collapse; width: 60%;">
    <tr style="background-color: #f2f2f2;">
        <th>STT</th>
        <th>Họ tên</th>
        <th>Điểm</th>
        <th>Xếp loại</th>
    </tr>

    <%-- Thay thế vòng lặp Java bằng c:forEach --%>
    <c:forEach var="sv" items="${studentList}" varStatus="status">
        <tr>
            <td style="text-align: center;">${status.count}</td>

                <%-- Dùng c:out chống lỗ hổng XSS --%>
            <td><c:out value="${sv.fullName}"/></td>

                <%-- Dùng EL bỏ dấu chấm phẩy rác --%>
            <td style="text-align: center;">${sv.score}</td>

                <%-- Thay thế logic if-else bằng c:choose --%>
            <td style="text-align: center; font-weight: bold;">
                <c:choose>
                    <c:when test="${sv.score >= 90}"><span style="color: green;">Xuất sắc</span></c:when>
                    <c:when test="${sv.score >= 80}"><span style="color: blue;">Giỏi</span></c:when>
                    <c:when test="${sv.score >= 70}"><span style="color: #d4a017;">Khá</span></c:when>
                    <c:when test="${sv.score >= 60}"><span style="color: orange;">Trung bình khá</span></c:when>
                    <c:when test="${sv.score >= 50}"><span style="color: gray;">Trung bình</span></c:when>
                    <c:otherwise><span style="color: red;">Yếu</span></c:otherwise>
                </c:choose>
            </td>
        </tr>
    </c:forEach>
</table>

</body>
</html>