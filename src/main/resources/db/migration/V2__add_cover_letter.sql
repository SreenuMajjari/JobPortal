
ALTER TABLE applications
    ADD COLUMN cover_letter_path VARCHAR(500);

ALTER TABLE applications
    ADD COLUMN cover_letter_text TEXT;
