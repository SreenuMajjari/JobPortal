package com.jobportal.dto.auth;

import com.jobportal.enums.Role;
import lombok.AllArgsConstructor;
import lombok.Data;

@Data
@AllArgsConstructor
public class AuthResponse {

    private Long id;
    private String firstName;
    private String lastName;
    private String email;
    private Role role;
    private String token;
}