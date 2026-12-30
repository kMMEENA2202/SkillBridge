package com.skillsbridge;

import org.springframework.data.jpa.repository.JpaRepository;

public interface AdminRepository
        extends JpaRepository<Admin, Long> {

    Admin findByEmail(String email);
    boolean existsByEmail(String email);

    boolean existsByPhone(String phone);
}
