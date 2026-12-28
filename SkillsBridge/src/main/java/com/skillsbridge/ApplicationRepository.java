package com.skillsbridge;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import java.util.List;

public interface ApplicationRepository extends JpaRepository<Application, Long> {
    
    List<Application> findByStudentEmail(String studentEmail);
    
    boolean existsByStudentEmailAndProgramId(String studentEmail, Long programId);

    // Direct database query se multiple program IDs ka count nikalne ke liye
    @Query("SELECT COUNT(a) FROM Application a WHERE a.programId IN :programIds")
    long countByProgramIdIn(@Param("programIds") List<Long> programIds);
}