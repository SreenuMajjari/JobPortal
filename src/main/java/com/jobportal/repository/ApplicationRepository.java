package com.jobportal.repository;

import com.jobportal.entity.JobApplication;
import com.jobportal.enums.ApplicationStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface ApplicationRepository extends JpaRepository<JobApplication, Long> {

    // Find applications submitted by a candidate
    List<JobApplication> findByCandidateId(Long candidateId);

    // Find applications received for a particular job
    List<JobApplication> findByJobId(Long jobId);

    // Find applications for all jobs belonging to an employer
    List<JobApplication> findByJobCompanyEmployerId(Long employerId);

    // Filter applications by status
    List<JobApplication> findByStatus(ApplicationStatus status);

    // Check whether a candidate has already applied for a job
    boolean existsByCandidateIdAndJobId(Long candidateId, Long jobId);

    boolean existsByResumeId(Long resumeId);

    // Find applications by job and status
    List<JobApplication> findByJobIdAndStatus(
            Long jobId, ApplicationStatus status);

    // Count applications received for a particular job
    long countByJobId(Long jobId);
}