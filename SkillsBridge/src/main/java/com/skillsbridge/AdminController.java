package com.skillsbridge;
import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.security.crypto.password.PasswordEncoder;
@Controller
@RequestMapping("/admin")
public class AdminController {

    private final AdminRepository adminRepository;
    private final UserRepository userRepository;
    private final CompanyRepository companyRepository;
    private final ProgramRepository programRepository;
    private final ApplicationRepository applicationRepository;
    private final PasswordEncoder passwordEncoder;

    public AdminController(
            AdminRepository adminRepository,
            UserRepository userRepository,
            CompanyRepository companyRepository,
            ProgramRepository programRepository,
            ApplicationRepository applicationRepository,
            PasswordEncoder passwordEncoder) {

        this.adminRepository = adminRepository;
        this.userRepository = userRepository;
        this.companyRepository = companyRepository;
        this.programRepository = programRepository;
        this.applicationRepository = applicationRepository;
        this.passwordEncoder = passwordEncoder;
    }

    // Admin Login
    @PostMapping("/login")
    public String login(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            Model model) {

        Admin admin = adminRepository.findByEmail(email.trim().toLowerCase());

        if (admin != null &&
            admin.getPassword() != null &&
            admin.getStatus().equals("ACTIVE")
            && passwordEncoder.matches(
                    password,
                    admin.getPassword()
            )) {

            session.setAttribute("loggedInAdmin", admin);

            return "redirect:/admin/dashboard";
        }

        model.addAttribute("error",
                "Invalid admin email or password.");

        return "admin-login";
    }

    // Admin Dashboard
    @GetMapping("/dashboard")
    public String dashboard(
            HttpSession session,
            Model model) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        model.addAttribute("totalStudents",
                userRepository.count());

        model.addAttribute("totalCompanies",
                companyRepository.count());

        model.addAttribute("totalPrograms",
                programRepository.count());

        model.addAttribute("totalApplications",
                applicationRepository.count());

        model.addAttribute("admin",
                session.getAttribute("loggedInAdmin"));

        return "admin-dashboard";
    }

    // View All Students
    @GetMapping("/students")
    public String students(
            HttpSession session,
            Model model) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        model.addAttribute("students",
                userRepository.findAll());

        return "admin-students";
    }

    // Delete Student
    @PostMapping("/delete-student/{id}")
    public String deleteStudent(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        userRepository.deleteById(id);

        redirectAttributes.addFlashAttribute(
                "success", "Student deleted successfully.");

        return "redirect:/admin/students";
    }

    // View Companies
    @GetMapping("/companies")
    public String companies(
            HttpSession session,
            Model model) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        model.addAttribute("companies",
                companyRepository.findAll());

        return "admin-companies";
    }

    // Delete Company
    @PostMapping("/delete-company/{id}")
    public String deleteCompany(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        companyRepository.deleteById(id);

        redirectAttributes.addFlashAttribute(
                "success", "Company deleted successfully.");

        return "redirect:/admin/companies";
    }

    // View Programs
    @GetMapping("/programs")
    public String programs(
            HttpSession session,
            Model model) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        model.addAttribute("programs",
                programRepository.findAll());

        return "admin-programs";
    }

    // Delete Program
    @PostMapping("/delete-program/{id}")
    public String deleteProgram(
            @PathVariable Long id,
            HttpSession session,
            RedirectAttributes redirectAttributes) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        programRepository.deleteById(id);

        redirectAttributes.addFlashAttribute(
                "success", "Program deleted successfully.");

        return "redirect:/admin/programs";
    }

    // View Applications
    @GetMapping("/applications")
    public String applications(
            HttpSession session,
            Model model) {

        if (session.getAttribute("loggedInAdmin") == null) {
            return "redirect:/admin/login";
        }

        model.addAttribute("applications",
                applicationRepository.findAll());

        return "admin-applications";
    }

    // Logout
    @GetMapping("/logout")
    public String logout(HttpSession session) {

        session.removeAttribute("loggedInAdmin");

        return "redirect:/admin/login";
    }
}
