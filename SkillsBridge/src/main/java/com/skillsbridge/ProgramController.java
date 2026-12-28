package com.skillsbridge;

import org.springframework.core.io.Resource;
import org.springframework.core.io.UrlResource;
import org.springframework.http.HttpHeaders;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import jakarta.servlet.http.HttpSession;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.util.List;
import java.util.Set;
import java.util.stream.Collectors;

@Controller
public class ProgramController {

    private final ProgramRepository programRepository;
    private final ApplicationRepository applicationRepository;
    private final CompanyRepository companyRepository;
    private final UserRepository userRepository;
    private final CertificateRepository certificateRepository;

    private static final String UPLOAD_DIR = "uploads/resumes/";

    public ProgramController(ProgramRepository programRepository, 
            ApplicationRepository applicationRepository,
            CompanyRepository companyRepository,
            UserRepository userRepository,
            CertificateRepository certificateRepository) {
this.programRepository = programRepository;
this.applicationRepository = applicationRepository;
this.companyRepository = companyRepository;
this.userRepository = userRepository;
this.certificateRepository = certificateRepository;
}

    @GetMapping("/company/post-program")
    public String showPostProgramPage(HttpSession session) {
        company company = (company) session.getAttribute("loggedInCompany");
        if (company == null) return "redirect:/company-login";
        return "post-program";
    }

    @PostMapping("/company/post-program")
    public String handlePostProgram(@RequestParam String title, 
                                    @RequestParam String description, 
                                    @RequestParam String duration, 
                                    @RequestParam String skillsRequired, 
                                    @RequestParam String opportunityType,
                                    @RequestParam String workMode,
                                    @RequestParam String companyDescription,
                                    HttpSession session) {
        company company = (company) session.getAttribute("loggedInCompany");
        if (company == null) return "redirect:/company-login";

        program prog = new program();
        prog.setTitle(title);
        prog.setDescription(description);
        prog.setDuration(duration);
        prog.setSkillsRequired(skillsRequired);
        prog.setCompanyEmail(company.getEmail());
        prog.setOpportunityType(opportunityType);
        prog.setWorkMode(workMode);
        prog.setCompanyDescription(companyDescription);
        
        programRepository.save(prog);
        return "redirect:/company/dashboard?success";
    }

    @GetMapping("/student/explore-programs")
    public String explorePrograms(@RequestParam(required = false) String keyword, 
                                  Model model, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        List<Application> studentApps = applicationRepository.findByStudentEmail(user.getEmail());
        Set<Long> appliedProgramIds = studentApps.stream()
                                                 .map(Application::getProgramId)
                                                 .collect(Collectors.toSet());
        model.addAttribute("appliedProgramIds", appliedProgramIds);

        if (keyword != null && !keyword.trim().isEmpty()) {
            model.addAttribute("programs", programRepository.findByTitleContainingIgnoreCaseOrSkillsRequiredContainingIgnoreCase(keyword.trim(), keyword.trim()));
            model.addAttribute("keyword", keyword);
        } else {
            model.addAttribute("programs", programRepository.findAll());
        }
        return "explore-programs";
    }

    // Clean Single-Column Job/Internship Detail Page
    @GetMapping("/student/program-detail")
    public String viewProgramDetail(@RequestParam Long id, Model model, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        program prog = programRepository.findById(id).orElse(null);
        if (prog == null) {
            return "redirect:/student/explore-programs";
        }

        company employer = companyRepository.findByEmail(prog.getCompanyEmail());
        boolean alreadyApplied = applicationRepository.existsByStudentEmailAndProgramId(user.getEmail(), id);

        model.addAttribute("program", prog);
        model.addAttribute("employer", employer);
        model.addAttribute("alreadyApplied", alreadyApplied);
        return "program-detail";
    }

    // NEW: Dedicated Company Overview Page (Shows ONLY essential company info + open roles)
    @GetMapping("/student/company-overview")
    public String viewCompanyOverview(@RequestParam String email, Model model, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        company employer = companyRepository.findByEmail(email.trim());
        List<program> companyPrograms = programRepository.findByCompanyEmail(email.trim());

        // Extract essential company description from their latest program post if available
        String overviewNote = "Verified hiring partner on Skill Bridge offering structured industry training and career opportunities.";
        if (companyPrograms != null && !companyPrograms.isEmpty()) {
            for (program p : companyPrograms) {
                if (p.getCompanyDescription() != null && !p.getCompanyDescription().trim().isEmpty()) {
                    overviewNote = p.getCompanyDescription();
                    break;
                }
            }
        }

        model.addAttribute("employer", employer);
        model.addAttribute("companyEmail", email);
        model.addAttribute("overviewNote", overviewNote);
        model.addAttribute("companyPrograms", companyPrograms);
        return "company-overview";
    }

    @PostMapping("/student/apply")
    public String applyProgram(@RequestParam Long programId, @RequestParam String programTitle, HttpSession session) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        boolean alreadyApplied = applicationRepository.existsByStudentEmailAndProgramId(user.getEmail(), programId);
        if (alreadyApplied) {
            return "redirect:/student/explore-programs?error=already_applied";
        }

        Application app = new Application();
        app.setStudentEmail(user.getEmail());
        app.setProgramId(programId);
        app.setProgramTitle(programTitle);
        app.setStatus("Pending");
        
        applicationRepository.save(app);
        return "redirect:/applications?success=applied";
    }

    @GetMapping("/company/applicants")
    public String manageApplicants(HttpSession session, Model model) {
        company company = (company) session.getAttribute("loggedInCompany");
        if (company == null) return "redirect:/company-login";

        List<program> companyPrograms = programRepository.findByCompanyEmail(company.getEmail());
        List<Long> programIds = companyPrograms.stream().map(program::getId).collect(Collectors.toList());

        List<Application> applications = applicationRepository.findAll().stream()
                .filter(app -> programIds.contains(app.getProgramId()))
                .collect(Collectors.toList());

        model.addAttribute("applications", applications);
        return "manage-applicants";
    }

    @GetMapping("/company/applicant-profile")
    public String viewApplicantProfile(@RequestParam Long applicationId, HttpSession session, Model model) {
        company comp = (company) session.getAttribute("loggedInCompany");
        if (comp == null) return "redirect:/company-login";

        Application app = applicationRepository.findById(applicationId).orElse(null);
        if (app == null) {
            return "redirect:/company/applicants";
        }

        User candidate = userRepository.findByEmail(app.getStudentEmail());
        program prog = programRepository.findById(app.getProgramId()).orElse(null);

        model.addAttribute("application", app);
        model.addAttribute("candidate", candidate);
        model.addAttribute("program", prog);
        return "applicant-profile";
    }

    @GetMapping("/company/view-resume")
    public ResponseEntity<Resource> viewCandidateResume(@RequestParam String fileName, HttpSession session) {
        if (session.getAttribute("loggedInCompany") == null) {
            return ResponseEntity.status(403).build();
        }
        try {
            Path filePath = Paths.get(UPLOAD_DIR).resolve(fileName).normalize();
            Resource resource = new UrlResource(filePath.toUri());
            if (resource.exists() && resource.isReadable()) {
                return ResponseEntity.ok()
                        .contentType(MediaType.APPLICATION_OCTET_STREAM)
                        .header(HttpHeaders.CONTENT_DISPOSITION, "inline; filename=\"" + resource.getFilename() + "\"")
                        .body(resource);
            }
        } catch (Exception e) {
            return ResponseEntity.notFound().build();
        }
        return ResponseEntity.notFound().build();
    }

    @GetMapping("/company/certificates")
    public String issueCertificatesPage(HttpSession session, Model model) {
        company comp = (company) session.getAttribute("loggedInCompany");
        if (comp == null) return "redirect:/company-login";
        
        // Is company dwara issue kiye gaye certificates ki list
        model.addAttribute("certificates", certificateRepository.findByCompanyEmail(comp.getEmail()));
        return "issue-certificates";
    }
    @PostMapping("/company/update-application-status")
    public String updateApplicationStatus(@RequestParam Long applicationId, @RequestParam String status, HttpSession session) {
        company company = (company) session.getAttribute("loggedInCompany");
        if (company == null) return "redirect:/company-login";

        Application app = applicationRepository.findById(applicationId).orElse(null);
        if (app != null) {
            app.setStatus(status);
            applicationRepository.save(app);
        }
        return "redirect:/company/applicants?updated=true";
    }
    @PostMapping("/company/issue-certificate")
    public String issueCertificate(@RequestParam String studentEmail, @RequestParam String programTitle, HttpSession session) {
        company comp = (company) session.getAttribute("loggedInCompany");
        if (comp == null) return "redirect:/company-login";

        Certificate cert = new Certificate();
        cert.setStudentEmail(studentEmail.trim());
        cert.setProgramTitle(programTitle);
        cert.setCompanyEmail(comp.getEmail());
        
        certificateRepository.save(cert);
        return "redirect:/company/certificates?success=issued";
    }

    // Student Certificates View Update
    @GetMapping("/certificates")
    public String studentCertificates(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        model.addAttribute("certificates", certificateRepository.findByStudentEmail(user.getEmail()));
        return "certificates";
    }
}