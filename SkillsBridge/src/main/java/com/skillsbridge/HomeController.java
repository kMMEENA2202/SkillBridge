package com.skillsbridge;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import jakarta.servlet.http.HttpSession;
import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.stream.Collectors;

@Controller
public class HomeController {
	
    private final UserRepository userRepository;
    private final CompanyRepository companyRepository;
    private final ProgramRepository programRepository;
    private final ApplicationRepository applicationRepository;

    // Directory to save uploaded resumes
    private static final String UPLOAD_DIR = "uploads/resumes/";

    public HomeController(UserRepository userRepository, 
                          CompanyRepository companyRepository, 
                          ProgramRepository programRepository, 
                          ApplicationRepository applicationRepository) {
        this.userRepository = userRepository;
        this.companyRepository = companyRepository;
        this.programRepository = programRepository;
        this.applicationRepository = applicationRepository;
    }

    @GetMapping("/")
    public String homePage() { return "index"; }

    @GetMapping("/index")
    public String indexPage() { return "index"; }

    @GetMapping("/login")
    public String loginPage(HttpSession session) {
        if (session.getAttribute("loggedInUser") != null) return "redirect:/student/dashboard";
    	return "login";
    }

    @GetMapping("/company-login")
    public String companyLoginPage(HttpSession session) {
        if (session.getAttribute("loggedInCompany") != null) return "redirect:/company/dashboard";
        return "company-login";
    }

    @GetMapping("/register")
    public String studentRegisterPage() { return "register"; }	

    @GetMapping("/company-register")
    public String companyRegisterPage() { return "company-register"; }

    @PostMapping("/login")
    public String studentLogin(@RequestParam String email, @RequestParam String password, 
                               HttpSession session, Model model) {
        User user = userRepository.findByEmail(email.trim());
        if (user != null && user.getPassword() != null && user.getPassword().equals(password)) {
            session.setAttribute("loggedInUser", user);
            return "redirect:/student/dashboard";
        }
        model.addAttribute("error", "Invalid student email or password.");
        return "login";
    }

    @PostMapping("/company-login")
    public String companyLogin(@RequestParam String email, @RequestParam String password, 
                               HttpSession session, Model model) {
        company comp = companyRepository.findByEmail(email.trim());
        if (comp != null && comp.getPassword() != null && comp.getPassword().equals(password)) {
            session.setAttribute("loggedInCompany", comp);
            return "redirect:/company/dashboard";
        }
        model.addAttribute("error", "Invalid company email or password.");
        return "company-login";
    }

    @PostMapping("/register")
    public String registerStudent(@RequestParam String name, @RequestParam String email, 
                                  @RequestParam String password, @RequestParam(required = false) String phone, 
                                  RedirectAttributes redirectAttributes) {
        
        // 1. Check if email already exists
        if (userRepository.findByEmail(email.trim()) != null) {
            redirectAttributes.addFlashAttribute("error", "This email is already registered.");
            return "redirect:/register";
        }

        // 2. Validate Password Complexity (1 Special Symbol, 1 Numeric, Min 8 chars)
        if (!PasswordValidator.isValid(password)) {
            redirectAttributes.addFlashAttribute("error", 
                "Password must be at least 8 characters long and include at least one uppercase letter, one lowercase letter, one number, and one special symbol.");
            return "redirect:/register";
        }

        // 3. Save User
        User user = new User();
        user.setName(name.trim());
        user.setEmail(email.trim());
        user.setPassword(password); // Note: Production me yahan PasswordEncoder.encode(password) use karein
        user.setPhone(phone);
        userRepository.save(user);
        
        return "redirect:/login?success=registered";
    }

    // New Endpoint to update profile skills and upload resume
    @PostMapping("/student/update-profile")
    public String updateProfile(@RequestParam String name,
                                @RequestParam(required = false) String phone,
                                @RequestParam(required = false) String education,
                                @RequestParam(required = false) String preferredLocation,
                                @RequestParam(required = false) String skills,
                                @RequestParam(value = "resumeFile", required = false) MultipartFile resumeFile,
                                HttpSession session, RedirectAttributes redirectAttributes) {
        User sessionUser = (User) session.getAttribute("loggedInUser");
        if (sessionUser == null) return "redirect:/login";

        User user = userRepository.findById(sessionUser.getId()).orElse(null);
        if (user != null) {
            if (name != null && !name.trim().isEmpty()) {
                user.setName(name.trim());
            }
            user.setPhone(phone != null ? phone.trim() : null);
            user.setEducation(education != null ? education.trim() : null);
            user.setPreferredLocation(preferredLocation != null ? preferredLocation.trim() : null);
            user.setSkills(skills != null ? skills.trim() : null);

            if (resumeFile != null && !resumeFile.isEmpty()) {
                try {
                    File uploadDir = new File(UPLOAD_DIR);
                    if (!uploadDir.exists()) uploadDir.mkdirs();

                    String fileName = System.currentTimeMillis() + "_" + resumeFile.getOriginalFilename();
                    Path filePath = Paths.get(UPLOAD_DIR + fileName);
                    Files.write(filePath, resumeFile.getBytes());

                    user.setResumePath(fileName);
                } catch (IOException e) {
                    redirectAttributes.addFlashAttribute("error", "Failed to upload resume.");
                    return "redirect:/profile";
                }
            }

            userRepository.save(user);
            session.setAttribute("loggedInUser", user);
            redirectAttributes.addFlashAttribute("success", "Profile updated successfully!");
        }
        return "redirect:/profile";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    @GetMapping("/student/dashboard")
    public String studentDashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) {
            return "redirect:/login";
        }
        
        // Database se current student ki applications nikal kar count bhejenge
        List<Application> myApplications = applicationRepository.findByStudentEmail(user.getEmail());
        int activeApplicationsCount = (myApplications != null) ? myApplications.size() : 0;

        model.addAttribute("dashboardTitle", "Learner Dashboard");
        model.addAttribute("user", user);
        model.addAttribute("activeApplicationsCount", activeApplicationsCount);
        return "student-dashboard";
    }

 // Company Dashboard Route with Real Applicants Count Logic
 // HomeController.java ke andar companyDashboard method ko update karein:
    @GetMapping("/company/dashboard")
    public String companyDashboard(HttpSession session, Model model) {
        company comp = (company) session.getAttribute("loggedInCompany");
        if (comp == null) {
            return "redirect:/company-login";
        }

        // 1. Is company ke saare programs nikal lo
        List<program> companyPrograms = programRepository.findByCompanyEmail(comp.getEmail());
        
        long realApplicantsCount = 0;
        int activeProgramsSize = 0;
        
        if (companyPrograms != null && !companyPrograms.isEmpty()) {
            activeProgramsSize = companyPrograms.size();
            List<Long> programIds = companyPrograms.stream().map(program::getId).collect(Collectors.toList());
            if (!programIds.isEmpty()) {
                realApplicantsCount = applicationRepository.countByProgramIdIn(programIds);
            }
        }

        model.addAttribute("company", comp);
        model.addAttribute("activeProgramsCount", activeProgramsSize);
        model.addAttribute("totalApplicantsCount", realApplicantsCount);
        model.addAttribute("myPrograms", companyPrograms); // <-- Yeh line add karni hai
        
        return "company-dashboard";
    }

    @GetMapping("/profile")
    public String studentProfile(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";
        model.addAttribute("user", userRepository.findById(user.getId()).orElse(user));
        return "profile";
    }

    @GetMapping("/applications")
    public String studentApplications(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";
        model.addAttribute("applications", applicationRepository.findByStudentEmail(user.getEmail()));
        return "applications";
    }
    @PostMapping("/company-register")
    public String registerCompany(@RequestParam String name,
                                  @RequestParam String contactPerson,
                                  @RequestParam String phone,
                                  @RequestParam String email,
                                  @RequestParam String password,
                                  RedirectAttributes redirectAttributes) {
        
        // Check if company email is already registered
        if (companyRepository.findByEmail(email.trim()) != null) {
            redirectAttributes.addFlashAttribute("error", "This company email is already registered.");
            return "redirect:/company-register";
        }

        // Create and save the new company entity
        company newCompany = new company();
        newCompany.setCompanyName(name.trim());
        newCompany.setContactPerson(contactPerson.trim());
        newCompany.setPhone(phone.trim());
        newCompany.setEmail(email.trim());
        newCompany.setPassword(password);

        companyRepository.save(newCompany);

        // Redirect to company login with the 'registered' query parameter expected by company-login.jsp
        return "redirect:/company-login?registered=true";
    }
}