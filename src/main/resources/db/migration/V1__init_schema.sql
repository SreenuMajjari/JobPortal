
-- 1. USERS
CREATE TABLE users (
                       id BIGSERIAL PRIMARY KEY,
                       first_name VARCHAR(100) NOT NULL,
                       last_name VARCHAR(100) NOT NULL,
                       email VARCHAR(150) NOT NULL UNIQUE,
                       password VARCHAR(255) NOT NULL,
                       role VARCHAR(20) NOT NULL
                           CHECK (role IN ('CANDIDATE', 'EMPLOYER', 'ADMIN')),
                       enabled BOOLEAN NOT NULL DEFAULT TRUE,
                       created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                       updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- 2. CANDIDATE PROFILES
CREATE TABLE candidate_profiles (
                                    id BIGSERIAL PRIMARY KEY,
                                    user_id BIGINT NOT NULL UNIQUE,
                                    phone VARCHAR(20),
                                    location VARCHAR(150),
                                    skills TEXT,
                                    experience VARCHAR(100),
                                    education TEXT,

                                    CONSTRAINT fk_candidate_user
                                        FOREIGN KEY (user_id) REFERENCES users(id)
                                            ON DELETE CASCADE
);

-- 3. COMPANIES
CREATE TABLE companies (
                           id BIGSERIAL PRIMARY KEY,
                           employer_id BIGINT NOT NULL,
                           name VARCHAR(150) NOT NULL,
                           description TEXT,
                           website VARCHAR(255),
                           location VARCHAR(150),
                           created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                           updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                           CONSTRAINT fk_company_employer
                               FOREIGN KEY (employer_id) REFERENCES users(id)
                                   ON DELETE RESTRICT,

                           CONSTRAINT uq_company_employer_name
                               UNIQUE (employer_id, name)
);

-- 4. JOBS
CREATE TABLE jobs (
                      id BIGSERIAL PRIMARY KEY,
                      company_id BIGINT NOT NULL,
                      title VARCHAR(150) NOT NULL,
                      description TEXT NOT NULL,
                      required_skills TEXT,
                      location VARCHAR(150),
                      min_salary DECIMAL(12,2),
                      max_salary DECIMAL(12,2),
                      job_type VARCHAR(30)
                          CHECK (job_type IN ('FULL_TIME', 'PART_TIME', 'CONTRACT', 'INTERNSHIP')),
                      workplace_type VARCHAR(20)
                          CHECK (workplace_type IN ('ONSITE', 'HYBRID', 'REMOTE')),
                      experience_required VARCHAR(100),
                      vacancies INTEGER CHECK (vacancies > 0),
                      application_deadline DATE,
                      status VARCHAR(30) NOT NULL DEFAULT 'DRAFT'
                          CHECK (status IN ('DRAFT', 'OPEN', 'CLOSED')),
                      created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                      updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                      published_at TIMESTAMP,

                      CONSTRAINT fk_job_company
                          FOREIGN KEY (company_id) REFERENCES companies(id)
                              ON DELETE RESTRICT,

                      CONSTRAINT chk_job_salary
                          CHECK (
                              min_salary IS NULL
                                  OR max_salary IS NULL
                                  OR min_salary <= max_salary
                              )
);

-- 5. RESUMES
CREATE TABLE resumes (
                         id BIGSERIAL PRIMARY KEY,
                         candidate_id BIGINT NOT NULL,
                         file_name VARCHAR(255) NOT NULL,
                         file_path VARCHAR(500) NOT NULL,
                         file_type VARCHAR(50),
                         uploaded_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                         CONSTRAINT fk_resume_candidate
                             FOREIGN KEY (candidate_id) REFERENCES users(id)
                                 ON DELETE RESTRICT
);

-- 6. APPLICATIONS
CREATE TABLE applications (
                              id BIGSERIAL PRIMARY KEY,
                              job_id BIGINT NOT NULL,
                              candidate_id BIGINT NOT NULL,
                              resume_id BIGINT,
                              status VARCHAR(30) NOT NULL DEFAULT 'PENDING'
                                  CHECK (status IN ('PENDING', 'SHORTLISTED', 'REJECTED', 'ACCEPTED')),
                              applied_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                              CONSTRAINT fk_application_job
                                  FOREIGN KEY (job_id) REFERENCES jobs(id)
                                      ON DELETE RESTRICT,

                              CONSTRAINT fk_application_candidate
                                  FOREIGN KEY (candidate_id) REFERENCES users(id)
                                      ON DELETE RESTRICT,

                              CONSTRAINT fk_application_resume
                                  FOREIGN KEY (resume_id) REFERENCES resumes(id)
                                      ON DELETE RESTRICT,

                              CONSTRAINT uq_candidate_job
                                  UNIQUE (candidate_id, job_id)
);

-- 7. SAVED JOBS
CREATE TABLE saved_jobs (
                            id BIGSERIAL PRIMARY KEY,
                            candidate_id BIGINT NOT NULL,
                            job_id BIGINT NOT NULL,
                            saved_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                            CONSTRAINT fk_saved_job_candidate
                                FOREIGN KEY (candidate_id) REFERENCES users(id)
                                    ON DELETE RESTRICT,

                            CONSTRAINT fk_saved_job_job
                                FOREIGN KEY (job_id) REFERENCES jobs(id)
                                    ON DELETE RESTRICT,

                            CONSTRAINT uq_saved_candidate_job
                                UNIQUE (candidate_id, job_id)
);

-- 8. NOTIFICATIONS
CREATE TABLE notifications (
                               id BIGSERIAL PRIMARY KEY,
                               user_id BIGINT NOT NULL,
                               title VARCHAR(200) NOT NULL,
                               message TEXT NOT NULL,
                               type VARCHAR(50),
                               is_read BOOLEAN NOT NULL DEFAULT FALSE,
                               created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

                               CONSTRAINT fk_notification_user
                                   FOREIGN KEY (user_id) REFERENCES users(id)
                                       ON DELETE RESTRICT
);

-- 9. EMAIL NOTIFICATIONS
CREATE TABLE email_notifications (
                                     id BIGSERIAL PRIMARY KEY,
                                     user_id BIGINT,
                                     recipient_email VARCHAR(150) NOT NULL,
                                     subject VARCHAR(255) NOT NULL,
                                     notification_type VARCHAR(50),
                                     status VARCHAR(20) NOT NULL DEFAULT 'PENDING'
                                         CHECK (status IN ('PENDING', 'SENT', 'FAILED')),
                                     error_message TEXT,
                                     created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
                                     sent_at TIMESTAMP,

                                     CONSTRAINT fk_email_notification_user
                                         FOREIGN KEY (user_id) REFERENCES users(id)
                                             ON DELETE SET NULL
);

-- INDEXES
CREATE INDEX idx_companies_employer
    ON companies(employer_id);

CREATE INDEX idx_jobs_company
    ON jobs(company_id);

CREATE INDEX idx_jobs_status
    ON jobs(status);

CREATE INDEX idx_jobs_location
    ON jobs(location);

CREATE INDEX idx_resumes_candidate
    ON resumes(candidate_id);

CREATE INDEX idx_applications_job
    ON applications(job_id);

CREATE INDEX idx_applications_candidate
    ON applications(candidate_id);

CREATE INDEX idx_applications_status
    ON applications(status);

CREATE INDEX idx_saved_jobs_candidate
    ON saved_jobs(candidate_id);

CREATE INDEX idx_notifications_user
    ON notifications(user_id);
