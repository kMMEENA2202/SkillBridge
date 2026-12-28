package com.skillsbridge;

import jakarta.persistence.*;

@Entity
@Table(name = "programs")
public class program {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "program_id")
    private Long id;

    private String title;
    
    @Column(length = 1000)
    private String description;
    
    private String duration;
    private String skillsRequired;
    
    @Column(name = "company_email")
    private String companyEmail;

    @Column(name = "opportunity_type")
    private String opportunityType; // "Job" or "Internship"

    @Column(name = "work_mode")
    private String workMode; // "Remote", "Hybrid", "Work from Home", "On-site"

    @Column(name = "company_description", length = 1000)
    private String companyDescription;

    // Getters and Setters
    public Long getId() { return id; }
    public void setId(Long id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getDuration() { return duration; }
    public void setDuration(String duration) { this.duration = duration; }

    public String getSkillsRequired() { return skillsRequired; }
    public void setSkillsRequired(String skillsRequired) { this.skillsRequired = skillsRequired; }

    public String getCompanyEmail() { return companyEmail; }
    public void setCompanyEmail(String companyEmail) { this.companyEmail = companyEmail; }

    public String getOpportunityType() { return opportunityType; }
    public void setOpportunityType(String opportunityType) { this.opportunityType = opportunityType; }

    public String getWorkMode() { return workMode; }
    public void setWorkMode(String workMode) { this.workMode = workMode; }

    public String getCompanyDescription() { return companyDescription; }
    public void setCompanyDescription(String companyDescription) { this.companyDescription = companyDescription; }
}