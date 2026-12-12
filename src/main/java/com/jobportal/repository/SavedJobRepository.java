package com.jobportal.repository;

import com.jobportal.entity.SavedJob;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;
import java.util.Optional;

public interface SavedJobRepository extends JpaRepository<SavedJob, Long> {

    // Get all jobs saved by a candidate
    List<SavedJob> findByCandidateId(Long candidateId);

    // Check whether a candidate has already saved a job
    boolean existsByCandidateIdAndJobId(Long candidateId, Long jobId);

    // Find a specific saved job
    Optional<SavedJob> findByCandidateIdAndJobId(Long candidateId, Long jobId);

    // Count how many jobs a candidate has saved
    long countByCandidateId(Long candidateId);
}