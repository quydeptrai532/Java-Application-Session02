package com.demo.controller;

import com.demo.model.Student;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.List;

/*
 * BÁO CÁO PHÂN TÍCH LỖI EX02:
 * 1. <%! private int requestCounter = 0; %> : Lỗi Race Condition. Do Tomcat chạy đa luồng, dùng biến toàn cục sẽ khiến các luồng giẫm đạp lên nhau, đếm sai số khi có nhiều người truy cập cùng lúc.
 * 2. : Dùng nhầm Comment HTML. Trình duyệt vẫn render ra, ấn F12 là lộ hết ghi chú nội bộ.
 * 3. <% for(...) { if... } %> : Vi phạm nguyên tắc Thin View (View chỉ để hiển thị). Nhét logic Java vào HTML làm code rối rắm, khó bảo trì.
 * 4. <%= sv.getFullName() %> : Lỗi bảo mật XSS (Cross-Site Scripting). Kẻ gian có thể nhập mã độc <script> vào tên để hack hệ thống.
 * 5. <%= sv.getScore()%>; : Lỗi cú pháp dư dấu chấm phẩy (;). Bản chất <%= %> đã là lệnh in rồi, thêm ; sẽ in thừa ký tự rác ra màn hình.
 */

@Controller
public class ReportController {

    @GetMapping("/")
    public String home() {
        return "redirect:/report";
    }

    @GetMapping("/report")
    public String showReport(Model model) {
        // Tạo dữ liệu giả theo đúng đề bài
        List<Student> students = new ArrayList<>();
        students.add(new Student("Nguyễn Thị Bình", 92));
        students.add(new Student("Trần Minh Khoa", 75));
        students.add(new Student("Lê Thu Hà", 55));
        students.add(new Student("Phạm Duy An", 48));

        model.addAttribute("studentList", students);
        model.addAttribute("reportTitle", "Báo cáo điểm cuối kỳ");
        return "report";
    }

}