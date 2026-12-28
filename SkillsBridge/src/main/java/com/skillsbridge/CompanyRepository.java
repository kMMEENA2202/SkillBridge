package com.skillsbridge;

import org.springframework.data.jpa.repository.JpaRepository;

public interface CompanyRepository extends JpaRepository<company, Long> {
    company findByEmail(String email);
}