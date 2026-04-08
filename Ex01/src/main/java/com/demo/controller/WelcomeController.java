package com.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

/*
 * BÁO CÁO PHÂN TÍCH LỖI EX01:
 * 1. Lỗi "/api/*" trong Initializer: Khiến DispatcherServlet chỉ nhận các link có chữ /api/. Truy cập thẳng /welcome sẽ bị bỏ qua và ném lỗi 404.
 * 2. Lỗi @ComponentScan: Trỏ nhầm vào package com.demo.service khiến Spring bị "mù", không nạp được WelcomeController vào hệ thống.
 * 3. Nếu chỉ sửa lỗi 1 mà không sửa lỗi 2: Vẫn văng 404 vì request vào được hệ thống nhưng không có Controller nào đứng ra xử lý.
 */
@Controller
public class WelcomeController {

    @GetMapping("/welcome")
    public String showWelcome(Model model) {
        model.addAttribute("staffName", "Nguyễn Văn An");
        model.addAttribute("department", "Phòng Kỹ thuật");
        return "welcome";
    }

    @GetMapping("/")
    public String home() {
        return "redirect:/welcome";
    }
}