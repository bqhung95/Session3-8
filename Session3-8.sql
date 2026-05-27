CREATE DATABASE CompanyDB;
CREATE SCHEMA Companys;
CREATE TABLE Companys.Departments(
    department_id SERIAL PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL
);
CREATE TABLE Companys.Employees(
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    dob DATE,
    department_id INT NOT NULL,
    CONSTRAINT fk_emp_department FOREIGN KEY (department_id) REFERENCES Companys.Departments(department_id)
);

CREATE TABLE Companys.Projects(
    project_id SERIAL PRIMARY KEY,
    project_name VARCHAR(100),
    start_date INT NOT NULL,
    end_date INT NOT NULL
);

CREATE TABLE Companys.EnployeeProjects(
    emp_id INT NOT NULL,
    project_id INT NOT NULL,
    CONSTRAINT fk_ep_emp FOREIGN KEY (emp_id) REFERENCES Companys.Employees(emp_id),
    CONSTRAINT fk_ep_project FOREIGN KEY (project_id) REFERENCES Companys.Projects(project_id)
);