package org.example.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

/*
 * BÁO CÁO PHÂN TÍCH SCOPE & BẪY DỮ LIỆU (EX03):
 * 1. Lỗi đăng nhập dùng Request Scope: Lỗi sai mật khẩu là tức thời (chỉ hiện 1 lần). Nếu lưu vào Session Scope, thông báo lỗi sẽ bị kẹt lại mãi mãi dù người dùng đã f5 trang.
 * 2. Biến totalViewCount dùng Application Scope: Vì đây là bộ đếm toàn hệ thống, ai vào cũng thấy số chung. Nếu dùng Session, mỗi nhân viên sẽ tự đếm từ 0, không tính chung được.
 * 3. Lỗi Race Condition: Xảy ra khi 2 nhân viên cùng truy cập trang Orders cùng lúc. Hệ thống sẽ đọc biến đếm, cùng cộng 1 rồi ghi đè lên nhau (bị mất 1 lượt view). Cách sửa: Dùng khối lệnh 'synchronized (application)' để xếp hàng các luồng.
 */

@Controller
public class AuthController {

    @GetMapping("/")
    public String home() {
        return "redirect:/login";
    }

    @GetMapping("/login")
    public String showLogin() {
        return "login";
    }

    @PostMapping("/login")
    public String processLogin(@RequestParam("username") String username,
                               @RequestParam("password") String password,
                               HttpSession session,
                               Model model) {

        // Kiểm tra tài khoản hardcode
        if (("admin".equals(username) && "admin123".equals(password)) ||
                ("staff".equals(username) && "staff123".equals(password))) {

            // Lưu dữ liệu vào Session Scope
            session.setAttribute("loggedUser", username);
            session.setAttribute("role", username.equals("admin") ? "Quản lý" : "Nhân viên");
            return "redirect:/orders";
        }

        // Lưu thông báo lỗi vào Request Scope (qua Model)
        model.addAttribute("error", "Sai tài khoản hoặc mật khẩu!");
        return "login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        // Hủy toàn bộ Session (Bẫy số 5: Ấn back trên trình duyệt sẽ không vào lại được)
        session.invalidate();
        return "redirect:/login";
    }
}