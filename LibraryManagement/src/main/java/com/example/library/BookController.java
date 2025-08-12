package com.example.library;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import java.util.Arrays;
import java.util.List;

@Controller
public class BookController {

    @GetMapping("/")
    public String home() {
        return "home"; // resolves to /WEB-INF/jsp/home.jsp
    }

    @GetMapping("/login")
    public String login() {
        return "login";
    }

    @GetMapping("/books")
    public String books(Model model) {
        // sample book list
        List<String> books = Arrays.asList(
            "Clean Code - Robert C. Martin",
            "Effective Java - Joshua Bloch",
            "Spring in Action - Craig Walls",
            "Head First Design Patterns - Eric Freeman"
        );
        model.addAttribute("books", books);
        return "books";
    }

    @GetMapping("/admin")
    public String admin() {
        return "admin";
    }
}
