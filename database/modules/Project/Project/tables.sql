CREATE DATABASE AIFreelanceDB;

USE  AIFreelanceDB;

CREATE TABLE Client(
   ClientID INT PRIMARY KEY IDENTITY(1001,1)
   );

INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;
INSERT INTO Client DEFAULT VALUES;

CREATE TABLE Project (
    ProjectID INT PRIMARY KEY IDENTITY(1,1),
    ClientID INT NOT NULL,
    ProjectTitle NVARCHAR(150) NOT NULL,
    ProjectDescription NVARCHAR(MAX) NOT NULL,
    Budget DECIMAL(10,2) NOT NULL,
    Deadline DATE NOT NULL,
    ProjectStatus NVARCHAR(30) DEFAULT 'Open',
    CreatedDate DATETIME DEFAULT GETDATE(),
    FOREIGN KEY (ClientID) REFERENCES Client(ClientID)
);

INSERT INTO Project(ClientID, ProjectTitle, ProjectDescription, Budget, Deadline, ProjectStatus)VALUES
(1, 'AI Chatbot Development', 'Develop an AI chatbot for customer support.', 50000.00, '2026-12-15', 'Open'),
(2, 'Website Development', 'Create a responsive business website.', 75000.00, '2026-12-20', 'Open'),
(3, 'Image Recognition System', 'Build an AI system to recognize images.', 100000.00, '2027-01-10', 'Open'),
(4, 'Data Analysis Project', 'Analyze sales data and generate reports.', 45000.00, '2026-12-30', 'Open'),
(5, 'Mobile App Development', 'Develop a mobile application for students.', 120000.00, '2027-01-20', 'Open'),
(6, 'AI Resume Screening', 'Create an AI-based resume screening system.', 85000.00, '2027-01-15', 'Open'),
(7, 'E-commerce Website', 'Build an online shopping platform.', 90000.00, '2027-02-01', 'Open'),
(8, 'Sentiment Analysis', 'Develop a system to analyze customer reviews.', 60000.00, '2027-01-25', 'Open'),
(9, 'AI Voice Assistant', 'Create a voice assistant using AI technology.', 110000.00, '2027-02-10', 'Open'),
(10, 'Recommendation System', 'Develop a product recommendation system.', 70000.00, '2027-02-15', 'Open');

SELECT * FROM Project;

CREATE TABLE AISkill(
     SkillID INT PRIMARY KEY IDENTITY(1,1)
     );

INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;
INSERT INTO AISkill DEFAULT VALUES;

CREATE TABLE Project_Requirement (
    RequirementID INT PRIMARY KEY IDENTITY(1,1),
    ProjectID INT NOT NULL,
    SkillID INT NOT NULL,
    RequiredLevel NVARCHAR(50),
    Description NVARCHAR(255),

    FOREIGN KEY (ProjectID) REFERENCES Project(ProjectID),
    FOREIGN KEY (SkillID) REFERENCES AISkill(SkillID)
);

INSERT INTO Project_Requirement
(ProjectID, SkillID, RequiredLevel, Description)
VALUES
(1, 1001, 'Beginner', 'Basic knowledge of chatbot development'),
(2, 1002, 'Intermediate', 'Experience in HTML, CSS and JavaScript'),
(3, 1003, 'Advanced', 'Knowledge of image recognition and computer vision'),
(4, 1004, 'Intermediate', 'Knowledge of Python and data analysis'),
(5, 1005, 'Advanced', 'Experience in mobile application development'),
(6, 1006, 'Intermediate', 'Knowledge of machine learning'),
(7, 1002, 'Advanced', 'Experience in e-commerce website development'),
(8, 1004, 'Intermediate', 'Knowledge of sentiment analysis'),
(9, 1007, 'Advanced', 'Experience in AI voice assistant development'),
(10, 1006, 'Intermediate', 'Knowledge of recommendation systems');

SELECT * FROM Project_Requirement;
