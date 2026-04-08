package org.example.controller;

import org.example.model.Event;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.ArrayList;
import java.util.List;

/*
 * BÁO CÁO PHÂN TÍCH BẢO MẬT (EX04):
 * 1. XSS là gì? XSS là lỗi hacker chèn mã script độc hại vào input. Nếu dùng ${keyword}, HTML sẽ render thẳng mã đó (gây popup). Dùng <c:out> sẽ tự động "escape" ký tự đặc biệt (VD: <script> thành &lt;script&gt;), biến nó thành văn bản thuần túy nên rất an toàn.
 * 2. <c:if> vs <c:choose>: <c:if> dùng cho điều kiện đơn lẻ (không có else). <c:choose> dùng khi có nhiều rẽ nhánh (if - else if - else). Ở phần "Giá vé", phải dùng <c:choose> vì có 2 luồng rõ ràng: Miễn phí hoặc Hiển thị giá tiền.
 * 3. Tại sao dùng <c:url>? Giúp chống lỗi hardcode link. Nếu mai sau project đổi Context Path (VD: từ "/" thành "/ticketing"), thì <c:url> sẽ tự động nối tên miền mới vào, còn thẻ href thường sẽ bị lỗi 404.
 */

@Controller
public class EventSearchController {

    @GetMapping("/")
    public String home() {
        return "redirect:/search";
    }

    @GetMapping("/search")
    public String searchEvents(@RequestParam(value = "keyword", defaultValue = "") String keyword, Model model) {

        // 1. Dữ liệu giả lập
        List<Event> allEvents = new ArrayList<>();
        allEvents.add(new Event(1, "Spring Framework Offline", "15/05/2026", 0, 50));
        allEvents.add(new Event(2, "Java <b>Core</b> Bootcamp", "20/05/2026", 500000, 5));
        allEvents.add(new Event(3, "Bảo mật Web XSS", "25/05/2026", 150000, 0));

        // 2. Lọc sự kiện theo từ khóa (Không phân biệt hoa thường)
        List<Event> results = new ArrayList<>();
        for (Event e : allEvents) {
            if (e.getName().toLowerCase().contains(keyword.toLowerCase())) {
                results.add(e);
            }
        }

        // 3. Đẩy sang View
        model.addAttribute("keyword", keyword);
        model.addAttribute("events", results);
        return "search";
    }
}