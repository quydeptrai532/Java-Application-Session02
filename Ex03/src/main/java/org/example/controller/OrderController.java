package org.example.controller;

import jakarta.servlet.ServletContext;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpSession;
import org.example.model.Order;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.ArrayList;
import java.util.Date;
import java.util.List;

@Controller
public class OrderController {

    @GetMapping("/orders")
    public String showOrders(HttpSession session, HttpServletRequest request, Model model) {
        // 1. Kiểm tra đăng nhập (Bẫy số 1)
        if (session.getAttribute("loggedUser") == null) {
            return "redirect:/login";
        }

        // 2. Xử lý đếm lượt xem toàn hệ thống (Chống Race Condition)
        ServletContext application = request.getServletContext();
        synchronized (application) {
            Integer count = (Integer) application.getAttribute("totalViewCount");
            if (count == null) count = 0;
            application.setAttribute("totalViewCount", count + 1);
        }

        // 3. Đổ dữ liệu giả vào Request Scope
        List<Order> orders = new ArrayList<>();
        orders.add(new Order("DH001", "Laptop Gaming", 25500000, new Date()));
        orders.add(new Order("DH002", "Bàn phím cơ", 1200000, new Date()));
        orders.add(new Order("DH003", "Màn hình 27 inch", 4500000, new Date()));

        model.addAttribute("orderList", orders);
        return "orders";
    }
}