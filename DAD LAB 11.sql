CREATE SEQUENCE department_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE project_seq START WITH 1 INCREMENT BY 1;
CREATE SEQUENCE staff_seq START WITH 1 INCREMENT BY 1;

CREATE TABLE Department (
    id NUMBER(19, 0) NOT NULL,
    name VARCHAR2(255),
    CONSTRAINT pk_department PRIMARY KEY (id)
);

CREATE TABLE Project (
    id NUMBER(19, 0) NOT NULL,
    title VARCHAR2(255),
    CONSTRAINT pk_project PRIMARY KEY (id)
);

CREATE TABLE Staff (
    id NUMBER(19, 0) NOT NULL,
    first_name VARCHAR2(255),
    last_name VARCHAR2(255),
    CONSTRAINT pk_staff PRIMARY KEY (id)
);

SELECT * FROM Staff, Department, Project;

SELECT * FROM Department;
SELECT * FROM Project;
SELECT * FROM Staff;

INSERT INTO Department (id, name) VALUES (department_seq.NEXTVAL, 'Human Resources');
INSERT INTO Department (id, name) VALUES (department_seq.NEXTVAL, 'IT Department');
INSERT INTO Department (id, name) VALUES (department_seq.NEXTVAL, 'Marketing');

INSERT INTO Project (id, title) VALUES (project_seq.NEXTVAL, 'Website Redesign');
INSERT INTO Project (id, title) VALUES (project_seq.NEXTVAL, 'Server Migration');
INSERT INTO Project (id, title) VALUES (project_seq.NEXTVAL, 'New App Launch');

INSERT INTO Staff (id, first_name, last_name) VALUES (staff_seq.NEXTVAL, 'Ali', 'Ahmad');
INSERT INTO Staff (id, first_name, last_name) VALUES (staff_seq.NEXTVAL, 'Siti', 'Nurhaliza');
INSERT INTO Staff (id, first_name, last_name) VALUES (staff_seq.NEXTVAL, 'John', 'Doe');

COMMIT;
-- Check the Department data (Should show 3 rows)
SELECT * FROM Department;

-- Check the Project data (Should show 3 rows)
SELECT * FROM Project;

-- Check the Staff data (Should show 3 rows)
SELECT * FROM Staff;
