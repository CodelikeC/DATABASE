-- MySQL 8.0.16+ | Destructive reset of campus_workshop only
DROP DATABASE IF EXISTS campus_workshop;
CREATE DATABASE campus_workshop CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
USE campus_workshop;

CREATE TABLE student (
  student_id INT NOT NULL,
  student_name VARCHAR(100) NOT NULL,
  email VARCHAR(255) NOT NULL,
  department VARCHAR(100) NOT NULL,
  CONSTRAINT pk_student PRIMARY KEY (student_id),
  CONSTRAINT uq_student_email UNIQUE (email)
) ENGINE=InnoDB;

CREATE TABLE organizer (
  organizer_id INT NOT NULL,
  organizer_name VARCHAR(100) NOT NULL,
  phone VARCHAR(25) NOT NULL,
  CONSTRAINT pk_organizer PRIMARY KEY (organizer_id)
) ENGINE=InnoDB;

CREATE TABLE venue (
  venue_id INT NOT NULL,
  venue_name VARCHAR(100) NOT NULL,
  seating_capacity INT NOT NULL,
  CONSTRAINT pk_venue PRIMARY KEY (venue_id),
  CONSTRAINT chk_venue_capacity CHECK (seating_capacity > 0)
) ENGINE=InnoDB;

-- Physical name workshop_event avoids ambiguity around EVENT.
CREATE TABLE workshop_event (
  event_id INT NOT NULL,
  title VARCHAR(150) NOT NULL,
  start_time DATETIME NOT NULL,
  capacity INT NOT NULL,
  delivery_mode VARCHAR(20) NOT NULL,
  organizer_id INT NOT NULL,
  venue_id INT NOT NULL,
  CONSTRAINT pk_workshop_event PRIMARY KEY (event_id),
  CONSTRAINT chk_event_capacity CHECK (capacity > 0),
  CONSTRAINT chk_delivery_mode CHECK (delivery_mode IN ('lab','studio','clinic')),
  CONSTRAINT fk_event_organizer FOREIGN KEY (organizer_id)
    REFERENCES organizer(organizer_id),
  CONSTRAINT fk_event_venue FOREIGN KEY (venue_id)
    REFERENCES venue(venue_id),
  INDEX idx_event_start_time(start_time),
  INDEX idx_event_organizer(organizer_id),
  INDEX idx_event_venue(venue_id)
) ENGINE=InnoDB;

CREATE TABLE registration (
  student_id INT NOT NULL,
  event_id INT NOT NULL,
  registered_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  status VARCHAR(20) NOT NULL DEFAULT 'registered',
  CONSTRAINT pk_registration PRIMARY KEY (student_id, event_id),
  CONSTRAINT chk_registration_status CHECK (status IN ('registered','cancelled')),
  CONSTRAINT fk_registration_student FOREIGN KEY (student_id)
    REFERENCES student(student_id),
  CONSTRAINT fk_registration_event FOREIGN KEY (event_id)
    REFERENCES workshop_event(event_id),
  INDEX idx_registration_event_status(event_id,status),
  INDEX idx_registration_student_status(student_id,status)
) ENGINE=InnoDB;

SELECT DATABASE() AS current_database;
