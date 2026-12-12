
package com.jobportal.repository;

import com.jobportal.entity.CandidateProfile;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;
import java.util.List;

public interface CandidateProfileRepository extends JpaRepository<CandidateProfile, Long> {

    // Find candidate profile using user ID
    Optional<CandidateProfile> findByUserId(Long userId);

    // Check whether a candidate profile exists
    boolean existsByUserId(Long userId);

    // Find profiles based on location
    List<CandidateProfile> findByLocationContainingIgnoreCase(String location);

    // Find profiles based on skills
    List<CandidateProfile> findBySkillsContainingIgnoreCase(String skill);

}
