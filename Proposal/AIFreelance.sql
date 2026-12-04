CREATE DATABASE AIFreelanceDB;

USE AIFreelanceDB;

CREATE TABLE dbo.Freelancer (
    FreelancerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Country NVARCHAR(50),
    Bio NVARCHAR(500),
    PasswordHash VARCHAR(255)
);

INSERT INTO dbo.Freelancer
(FullName, Email, Phone, Country, Bio)
VALUES
('Nimal Perera','nimal@example.com','0700000001','Sri Lanka','Python Developer'),
('Amaya Silva','amaya@example.com','0700000002','Sri Lanka','AI Developer'),
('Sarah Smith','sarah@example.com','0700000003','Australia','Data Analyst'),
('John Brown','john@example.com','0700000004','USA','Machine Learning Engineer'),
('Kavindi Fernando','kavindi@example.com','0700000005','Sri Lanka','Data Scientist'),
('David Lee','david@example.com','0700000006','Canada','AI Researcher'),
('Emma Wilson','emma@example.com','0700000007','UK','NLP Developer'),
('Kasun Jayasinghe','kasun@example.com','0700000008','Sri Lanka','Chatbot Developer'),
('Olivia Taylor','olivia@example.com','0700000009','New Zealand','Computer Vision Engineer'),
('Daniel Martin','daniel@example.com','0700000010','Germany','Deep Learning Engineer');



CREATE TABLE dbo.Client (
    ClientID INT IDENTITY(1,1) PRIMARY KEY
);

INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;
INSERT INTO dbo.Client DEFAULT VALUES;


CREATE TABLE dbo.Project (
    ProjectID INT IDENTITY(1,1) PRIMARY KEY,
    ClientID INT NOT NULL,
    ProjectTitle NVARCHAR(150) NOT NULL,
    ProjectDescription NVARCHAR(MAX) NOT NULL,
    Budget DECIMAL(10,2) NOT NULL,
    Deadline DATE NOT NULL,
    ProjectStatus NVARCHAR(30) DEFAULT 'Open',
    CreatedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (ClientID)
    REFERENCES dbo.Client(ClientID)
);

INSERT INTO dbo.Project
(ClientID, ProjectTitle, ProjectDescription, Budget, Deadline, ProjectStatus)
VALUES
(1001,'AI Chatbot Development','Develop an AI chatbot for customer support.',50000,'2026-12-15','Open'),
(1002,'Website Development','Create a responsive business website.',75000,'2026-12-20','Open'),
(1003,'Image Recognition System','Build an AI system to recognize images.',100000,'2027-01-10','Open'),
(1004,'Data Analysis Project','Analyze sales data and generate reports.',45000,'2026-12-30','Open'),
(1005,'Mobile App Development','Develop a mobile application for students.',120000,'2027-01-20','Open'),
(1006,'AI Resume Screening','Create an AI-based resume screening system.',85000,'2027-01-15','Open'),
(1007,'E-commerce Website','Build an online shopping platform.',90000,'2027-02-01','Open'),
(1008,'Sentiment Analysis','Develop a system to analyze customer reviews.',60000,'2027-01-25','Open'),
(1009,'AI Voice Assistant','Create a voice assistant using AI technology.',110000,'2027-02-10','Open'),
(10,'Recommendation System','Develop a product recommendation system.',70000,'2027-02-15','Open');


CREATE TABLE dbo.Proposal (
    ProposalID INT IDENTITY(1,1) PRIMARY KEY,
    ProjectID INT NOT NULL,
    FreelancerID INT NOT NULL,
    ProposedBudget DECIMAL(10,2) NOT NULL,
    CoverLetter NVARCHAR(1000) NOT NULL,
    Status NVARCHAR(20) DEFAULT 'Pending',
    SubmittedDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (ProjectID)
    REFERENCES dbo.Project(ProjectID),

    FOREIGN KEY (FreelancerID)
    REFERENCES dbo.Freelancer(FreelancerID),

    CONSTRAINT UQ_Project_Freelancer
    UNIQUE (ProjectID, FreelancerID),

    CHECK (ProposedBudget > 0),

    CHECK (Status IN ('Pending','Accepted','Rejected'))
);

INSERT INTO dbo.Proposal
(ProjectID, FreelancerID, ProposedBudget, CoverLetter, Status)
VALUES
(2,1,45000,'AI chatbot development experience.','Pending'),
(3,2,48000,'Experienced in AI development.','Pending'),
(4,3,55000,'Strong machine learning skills.','Pending'),
(5,4,52000,'I can complete this project.','Pending'),
(6,5,60000,'Experienced in Python and AI.','Pending'),
(7,6,58000,'Skilled in AI model development.','Pending'),
(8,7,40000,'I can develop an AI solution.','Pending'),
(9,8,42000,'Experienced in data analysis.','Pending'),
(10,9,65000,'Experienced in AI projects.','Pending'),
(11,10,62000,'Experienced in deep learning.','Pending');



CREATE TABLE dbo.Project_Assignment (
    AssignmentID INT IDENTITY(1,1) PRIMARY KEY,
    ProposalID INT NOT NULL UNIQUE,
    ProjectID INT NOT NULL UNIQUE,
    FreelancerID INT NOT NULL,
    AssignedDate DATETIME DEFAULT GETDATE(),
    Status NVARCHAR(20) DEFAULT 'Assigned',

    FOREIGN KEY (ProposalID)
    REFERENCES dbo.Proposal(ProposalID),

    FOREIGN KEY (ProjectID)
    REFERENCES dbo.Project(ProjectID),

    FOREIGN KEY (FreelancerID)
    REFERENCES dbo.Freelancer(FreelancerID),

    CHECK (Status IN ('Assigned','Completed','Cancelled'))
);

INSERT INTO dbo.Project_Assignment
(ProposalID, ProjectID, FreelancerID, Status)
VALUES
(1,1,1,'Assigned'),
(2,2,2,'Assigned'),
(3,3,3,'Assigned'),
(4,4,4,'Assigned'),
(5,5,5,'Assigned'),
(6,6,6,'Assigned'),
(7,7,7,'Assigned'),
(8,8,8,'Assigned'),
(9,9,9,'Assigned'),
(10,10,10,'Assigned');


SELECT * FROM dbo.Freelancer;
SELECT * FROM dbo.Client;
SELECT * FROM dbo.Project;
SELECT * FROM dbo.Proposal;
SELECT * FROM dbo.Project_Assignment;

GO

CREATE TRIGGER dbo.trg_AfterProjectAssignment

ON dbo.Project_Assignment

AFTER INSERT

AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS
    (
        SELECT 1
        FROM inserted i
        INNER JOIN dbo.Proposal p
        ON i.ProposalID = p.ProposalID

        WHERE i.ProjectID <> p.ProjectID
        OR i.FreelancerID <> p.FreelancerID
        OR p.Status <> 'Pending'
    )
    BEGIN
        THROW 50001, 'Invalid proposal assignment.', 1;
    END;

    UPDATE p
    SET Status =
        CASE
            WHEN p.ProposalID = i.ProposalID
            THEN 'Accepted'
            ELSE 'Rejected'
        END
    FROM dbo.Proposal p
    INNER JOIN inserted i
    ON p.ProjectID = i.ProjectID
    WHERE p.Status = 'Pending';

    UPDATE pr
    SET ProjectStatus = 'In Progress'
    FROM dbo.Project pr
    INNER JOIN inserted i
    ON pr.ProjectID = i.ProjectID;

END;
GO
SELECT * FROM dbo.Proposal;

SELECT * FROM dbo.Project_Assignment;

SELECT ProjectID, ProjectTitle, ProjectStatus
FROM dbo.Project;



SELECT
    p.ProposalID,
    pr.ProjectTitle,
    f.FullName,
    p.ProposedBudget,
    p.CoverLetter,
    p.Status

FROM dbo.Proposal p

INNER JOIN dbo.Project pr
ON p.ProjectID = pr.ProjectID

INNER JOIN dbo.Freelancer f
ON p.FreelancerID = f.FreelancerID;


SELECT
    ProposalID,
    ProjectID,
    FreelancerID,
    Status
FROM dbo.Proposal
ORDER BY ProposalID;

UPDATE p
SET p.Status = 'Accepted'
FROM dbo.Proposal p
INNER JOIN dbo.Project_Assignment a
    ON p.ProposalID = a.ProposalID
WHERE p.ProjectID = a.ProjectID
  AND p.FreelancerID = a.FreelancerID;

  SELECT
    ProposalID,
    ProjectID,
    FreelancerID,
    Status
FROM dbo.Proposal
ORDER BY ProposalID;

SELECT
    ProjectID,
    ProjectTitle,
    ProjectStatus
FROM dbo.Project;

SELECT
    p.ProjectID,
    p.ProjectTitle
FROM dbo.Project p
LEFT JOIN dbo.Project_Assignment a
    ON p.ProjectID = a.ProjectID
WHERE a.ProjectID IS NULL;

EXEC sp_help 'dbo.Project';

SELECT TOP 1 *
FROM dbo.Project;

INSERT INTO dbo.Project
(
    ClientID,
    ProjectTitle,
    ProjectDescription,
    Budget,
    Deadline,
    ProjectStatus
)
VALUES
(
    1001,
    'AI Website Assistant',
    'Develop an AI assistant for a business website.',
    60000,
    '2027-01-15',
    'Open'
);

SELECT *
FROM dbo.Project
ORDER BY ProjectID;

SELECT * FROM dbo.Project_Assignment;

UPDATE dbo.Project
SET ProjectStatus = 'In Progress'
WHERE ProjectStatus = 'Open'
AND ProjectID IN (
    SELECT ProjectID
    FROM dbo.Project_Assignment
    WHERE Status = 'Assigned'
);

SELECT ProjectID, ProjectStatus
FROM dbo.Project;