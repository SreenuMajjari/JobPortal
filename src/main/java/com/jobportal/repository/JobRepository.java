
package com.jobportal.repository;

import com.jobportal.entity.Job;
import com.jobportal.enums.JobStatus;
import com.jobportal.enums.JobType;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface JobRepository extends JpaRepository<Job, Long> {

    // Jobs belonging to a specific company
    List<Job> findByCompanyId(Long companyId);

    // Jobs based on their status
    List<Job> findByStatus(JobStatus status);

    // All jobs posted by a specific employer
    List<Job> findByCompanyEmployerId(Long employerId);

    // Search jobs by role or related skills
    List<Job> findByTitleContainingIgnoreCaseOrRequiredSkillsContainingIgnoreCase(
            String title, String skills);

    // Search by company, job type and location
    List<Job> findByCompany_NameIgnoreCaseAndJobTypeAndLocationContainingIgnoreCaseAndStatus(
            String companyName, JobType jobType, String location, JobStatus status);


    List<Job> findByRequiredSkillsContainingIgnoreCaseAndStatus(
            String skill, JobStatus status);

    boolean existsByCompanyId(Long companyId);

}
