package com.jobportal.repository;

import com.jobportal.entity.EmailNotification;
import com.jobportal.enums.EmailStatus;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface EmailNotificationRepository extends JpaRepository<EmailNotification, Long> {

    // Get all email notifications for a user
    List<EmailNotification> findByUserId(Long userId);

    // Get emails based on delivery status
    List<EmailNotification> findByStatus(EmailStatus status);

    // Get emails that are still pending
    List<EmailNotification> findByStatusOrderByCreatedAtAsc(EmailStatus status);

    // Count failed emails
    long countByStatus(EmailStatus status);
}