package com.skillsbridge;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.List;

public interface CertificateRepository extends JpaRepository<Certificate, Long> {
    List<Certificate> findByStudentEmail(String studentEmail);
    List<Certificate> findByCompanyEmail(String companyEmail);
}