package com.skillsbridge;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/admin")
public class AdminAuthController {

    @GetMapping("/register")
    public String showAdminRegisterPage() {
        return "admin-register";
    }

    @GetMapping("/login")
    public String showAdminLoginPage() {
        return "admin-login";
    }
}
