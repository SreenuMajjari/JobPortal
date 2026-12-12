package com.jobportal.repository;

import com.jobportal.entity.Notification;
import org.springframework.data.jpa.repository.JpaRepository;

import java.util.List;

public interface NotificationRepository extends JpaRepository<Notification, Long> {

    // Get all notifications for a particular user
    List<Notification> findByUserIdOrderByCreatedAtDesc(Long userId);

    // Get unread notifications
    List<Notification> findByUserIdAndIsReadFalseOrderByCreatedAtDesc(Long userId);

    // Count unread notifications
    long countByUserIdAndIsReadFalse(Long userId);
}