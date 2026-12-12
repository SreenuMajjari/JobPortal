
package com.jobportal.repository;

import com.jobportal.entity.Resume;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ResumeRepository extends JpaRepository<Resume, Long> {

    // Retrieve all resumes uploaded by a candidate
    List<Resume> findByCandidateId(Long candidateId);
}
