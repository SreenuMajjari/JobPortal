package com.jobportal.controller;

import com.jobportal.dto.auth.*;
import com.jobportal.service.AuthService;
import jakarta.validation.Valid;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

@RestController
@RequestMapping("/api/auth")
public class AuthController {

    private final AuthService authService;

    public AuthController(AuthService authService) {
        this.authService = authService;
    }

    @PostMapping("/register/candidate")
    public ResponseEntity<AuthResponse> registerCandidate(
            @Valid @RequestBody CandidateRegisterRequest request) {

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(authService.registerCandidate(request));
    }

    @PostMapping("/register/employer")
    public ResponseEntity<AuthResponse> registerEmployer(
            @Valid @RequestBody EmployerRegisterRequest request) {

        return ResponseEntity
                .status(HttpStatus.CREATED)
                .body(authService.registerEmployer(request));
    }

    @PostMapping("/login")
    public ResponseEntity<AuthResponse> login(
            @Valid @RequestBody LoginRequest request) {

        return ResponseEntity.ok(authService.login(request));
    }
}