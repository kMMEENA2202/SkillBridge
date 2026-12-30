package com.skillsbridge;
import org.springframework.security.crypto.password.PasswordEncoder;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/admin")
public class AdminAuthController {

	private final AdminRepository adminRepository;
    private final PasswordEncoder passwordEncoder;

    public AdminAuthController(
            AdminRepository adminRepository,
            PasswordEncoder passwordEncoder) {

        this.adminRepository = adminRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // Open Registration Page
    @GetMapping("/register")
    public String showAdminRegisterPage() {
        return "admin-register";
    }

    // Register Admin
    @PostMapping("/register")
    public String registerAdmin(
            @RequestParam("fullName") String fullName,
            @RequestParam("email") String email,
            @RequestParam("phone") String phone,
            @RequestParam("password") String password,
            @RequestParam("confirmPassword") String confirmPassword,
            Model model,
            RedirectAttributes redirectAttributes) {

        email = email.trim().toLowerCase();
        phone = phone.trim();

        if (!password.equals(confirmPassword)) {
            model.addAttribute("error",
                    "Passwords do not match!");
            return "admin-register";
        }

        if (adminRepository.existsByEmail(email)) {
            model.addAttribute("error",
                    "Email already registered!");
            return "admin-register";
        }

        if (adminRepository.existsByPhone(phone)) {
            model.addAttribute("error",
                    "Phone number already registered!");
            return "admin-register";
        }

        Admin admin = new Admin();

        admin.setName(fullName.trim());
        admin.setEmail(email);
        admin.setPhone(phone);

        // Encrypt password using BCrypt
        admin.setPassword(
                passwordEncoder.encode(password)
        );

        admin.setRole("ADMIN");
        admin.setStatus("ACTIVE");

        // Save administrator in Oracle database
        adminRepository.save(admin);

        redirectAttributes.addFlashAttribute(
                "success",
                "Admin registration successful! Please login."
        );

        return "redirect:/admin/login";
    }

    @GetMapping("/login")
    public String showAdminLoginPage() {
        return "admin-login";
    }
}
