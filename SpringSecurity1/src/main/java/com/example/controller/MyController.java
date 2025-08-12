package com.example.controller;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MyController {

    @GetMapping("/")
    public String home() {
        return "home"; // Returns to /WEB-INF/views/home.jsp
    }

    @GetMapping("/login")
    public String login() {
        return "login"; // Returns to /WEB-INF/views/login.jsp
    }

    @GetMapping("/protected")
    public String protectedPage() {
        return "protected"; // Returns to /WEB-INF/views/protected.jsp
    }
}