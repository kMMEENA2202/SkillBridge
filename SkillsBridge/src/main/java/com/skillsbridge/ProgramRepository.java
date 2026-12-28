package com.skillsbridge;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface ProgramRepository extends JpaRepository<program, Long> {
    
    // Purana method
    List<program> findByCompanyEmail(String companyEmail);
    
    // Naya Search method: Title ya SkillsRequired mein keyword match karne ke liye
    List<program> findByTitleContainingIgnoreCaseOrSkillsRequiredContainingIgnoreCase(String title, String skillsRequired);
}