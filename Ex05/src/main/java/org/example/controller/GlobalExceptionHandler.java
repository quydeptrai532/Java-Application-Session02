package org.example.controller;

import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;

/*
 * BÁO CÁO LÝ THUYẾT - EX05:
 * 1. @ControllerAdvice là gì? Nó giống như một "tấm lưới" tóm gọn mọi lỗi (Exception) văng ra từ BẤT KỲ Controller nào trong hệ thống.
 * 2. Lợi ích: Thay vì phải viết try-catch thủ công ở từng hàm, ta chỉ cần viết xử lý lỗi ở đây 1 lần duy nhất, giúp code Controller sạch sẽ và dễ bảo trì hơn rất nhiều.
 * 3. Phân quyền hiển thị: Lưu Role (Manager/Staff) vào Session khi đăng nhập. Tại View (JSP), dùng thẻ <c:choose> kiểm tra Role, nếu là Manager thì in lương, nếu là Staff thì in chữ "***".
 */

@ControllerAdvice
public class GlobalExceptionHandler {

    // Bắt toàn bộ các lỗi Exception chung
    @ExceptionHandler(Exception.class)
    public String handleGeneralError(Exception ex, Model model) {
        model.addAttribute("errorMessage", ex.getMessage());
        return "error"; // Nhảy sang trang báo lỗi thân thiện
    }
}