package org.example.controller;

import jakarta.servlet.http.HttpSession;
import org.example.model.Employee;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.Arrays;
import java.util.List;

@Controller
public class HrController {

    @GetMapping("/")
    public String home() { return "redirect:/login"; }

    @GetMapping("/login")
    public String showLogin() { return "login"; }

    @PostMapping("/login")
    public String login(@RequestParam("username") String u, @RequestParam("password") String p, HttpSession session, Model model) {
        // Tài khoản Quản lý
        if ("hr_manager".equals(u) && "hr123".equals(p)) {
            session.setAttribute("loggedUser", "Sếp Tổng");
            session.setAttribute("role", "Manager");
            return "redirect:/employees";
        }
        // Tài khoản Nhân viên
        else if ("hr_staff".equals(u) && "staff456".equals(p)) {
            session.setAttribute("loggedUser", "Nhân viên quèn");
            session.setAttribute("role", "Staff");
            return "redirect:/employees";
        }

        model.addAttribute("error", "Sai tài khoản!");
        return "login";
    }

    @GetMapping("/employees")
    public String showEmployees(HttpSession session, Model model) {
        if (session.getAttribute("loggedUser") == null) return "redirect:/login";

        List<Employee> list = Arrays.asList(
                new Employee("NV01", "Nguyễn Văn An", "IT", 25000000),
                new Employee("NV02", "Trần Thị Bình", "Kế toán", 15000000),
                new Employee("NV03", "Lê Hữu Trí", "Marketing", 18000000)
        );
        model.addAttribute("empList", list);
        return "employees";
    }

    // Nút để test thử chức năng bắt lỗi tự động của GlobalExceptionHandler
    @GetMapping("/test-error")
    public String triggerError() {
        throw new RuntimeException("Hệ thống bị sập do có người làm đổ cafe vào server!");
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate(); return "redirect:/login";
    }
}