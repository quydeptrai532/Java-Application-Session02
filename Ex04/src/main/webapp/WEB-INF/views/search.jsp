<%--
  Created by IntelliJ IDEA.
  User: HP
  Date: 4/8/2026
  Time: 11:49 AM
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>
<%@ taglib prefix="fn" uri="jakarta.tags.functions" %>

<html>
<head>
    <title>Tìm kiếm sự kiện</title>
</head>
<body style="font-family: Arial, sans-serif; padding: 20px;">

<%-- A. Header tìm kiếm (Dùng c:out chống XSS ở đây) --%>
<h2 style="color: #2c3e50;">
    Kết quả tìm kiếm cho:
    <span style="color: #e74c3c;">
            <c:out value="${empty keyword ? '(Tất cả)' : keyword}"/>
        </span>
</h2>

<c:choose>
    <%-- Bẫy số 3: Nếu mảng rỗng thì báo lỗi --%>
    <c:when test="${empty events}">
        <p style="color: red; font-style: italic;">Không tìm thấy sự kiện nào phù hợp.</p>
    </c:when>

    <%-- Nếu có dữ liệu thì in ra bảng --%>
    <c:otherwise>
        <p>Tìm thấy <b>${fn:length(events)}</b> sự kiện.</p>

        <table border="1" cellpadding="10" cellspacing="0" style="border-collapse: collapse; width: 80%;">
            <tr style="background-color: #f8f9fa;">
                <th>STT</th>
                <th>Tên sự kiện</th>
                <th>Ngày tổ chức</th>
                <th>Giá vé</th>
                <th>Vé còn lại</th>
                <th>Thao tác</th>
            </tr>

            <c:forEach var="event" items="${events}" varStatus="status">
                <tr>
                    <td style="text-align: center;">${status.count}</td>

                        <%-- CHỐNG XSS BẰNG C:OUT BẮT BUỘC Ở ĐÂY --%>
                    <td><c:out value="${event.name}"/></td>

                    <td style="text-align: center;">${event.date}</td>

                        <%-- Logic hiển thị Giá vé --%>
                    <td style="text-align: right;">
                        <c:choose>
                            <c:when test="${event.price == 0}">
                                <span style="background: #28a745; color: white; padding: 3px 8px; border-radius: 4px;">MIỄN PHÍ</span>
                            </c:when>
                            <c:otherwise>
                                <fmt:formatNumber value="${event.price}" pattern="#,##0 VNĐ"/>
                            </c:otherwise>
                        </c:choose>
                    </td>

                        <%-- Logic hiển thị Trạng thái vé --%>
                    <td style="text-align: center;">
                        <c:choose>
                            <c:when test="${event.remainingTickets == 0}">
                                <span style="color: red; font-weight: bold;">HẾT VÉ</span>
                            </c:when>
                            <c:when test="${event.remainingTickets < 10}">
                                <span style="color: #fd7e14; font-weight: bold;">Sắp hết (còn ${event.remainingTickets} vé)</span>
                            </c:when>
                            <c:otherwise>
                                <span style="color: #007bff; font-weight: bold;">${event.remainingTickets}</span>
                            </c:otherwise>
                        </c:choose>
                    </td>

                        <%-- Logic nút Đặt vé --%>
                    <td style="text-align: center;">
                        <c:choose>
                            <c:when test="${event.remainingTickets == 0}">
                                <button disabled style="background-color: #ccc; cursor: not-allowed; padding: 5px 10px;">Đặt vé</button>
                            </c:when>
                            <c:otherwise>
                                <a href="<c:url value='/events/${event.id}/book'/>">
                                    <button style="background-color: #007bff; color: white; cursor: pointer; padding: 5px 10px; border: none;">Đặt vé</button>
                                </a>
                            </c:otherwise>
                        </c:choose>
                    </td>
                </tr>
            </c:forEach>
        </table>
    </c:otherwise>
</c:choose>

<hr style="margin-top: 30px;"/>
<%-- C. Footer theo yêu cầu đề bài --%>
<div style="background-color: #e9ecef; padding: 15px; border-radius: 5px;">
    <c:if test="${not empty events}">
        <%-- Đổi tên sự kiện đầu tiên thành chữ In hoa --%>
        <p style="margin: 0 0 10px 0;">🌟 Sự kiện nổi bật: <b><c:out value="${fn:toUpperCase(events[0].name)}"/></b></p>
    </c:if>

    <p style="margin: 0;">🔍 Số ký tự của từ khóa tìm kiếm: <b>${fn:length(keyword)}</b> ký tự.</p>
</div>

</body>
</html>