USE AIFreelanceDB;
GO

-- 1. Create Freelancer Table

CREATE TABLE dbo.Freelancer (
    FreelancerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Country NVARCHAR(50),
    Bio NVARCHAR(500),
    PasswordHash VARCHAR(255)
);


-- 2. Create AI Skill Table

CREATE TABLE dbo.AI_Skill (
    SkillID INT IDENTITY(1,1) PRIMARY KEY,
    SkillName NVARCHAR(100) NOT NULL UNIQUE,
    Description NVARCHAR(250)
);


-- 3. Create Freelancer Skill Table

CREATE TABLE dbo.Freelancer_Skill (
    FreelancerID INT NOT NULL,
    SkillID INT NOT NULL,
    ExperienceYears INT,

    PRIMARY KEY (FreelancerID, SkillID),

    FOREIGN KEY (FreelancerID)
    REFERENCES dbo.Freelancer(FreelancerID),

    FOREIGN KEY (SkillID)
    REFERENCES dbo.AI_Skill(SkillID),

    CONSTRAINT CHK_ExperienceYears
    CHECK (ExperienceYears >= 0)
);


-- 4. Insert Freelancer Details

INSERT INTO dbo.Freelancer
(FullName, Email, Phone, Country, Bio)
VALUES
('Nimal Perera', 'nimal@example.com', '0700000001', 'Sri Lanka', 'Python Developer'),
('Amaya Silva', 'amaya@example.com', '0700000002', 'Sri Lanka', 'AI Developer'),
('Sarah Smith', 'sarah@example.com', '0700000003', 'Australia', 'Data Analyst'),
('John Brown', 'john@example.com', '0700000004', 'USA', 'Machine Learning Engineer'),
('Kavindi Fernando', 'kavindi@example.com', '0700000005', 'Sri Lanka', 'Data Scientist'),
('David Lee', 'david@example.com', '0700000006', 'Canada', 'AI Researcher'),
('Emma Wilson', 'emma@example.com', '0700000007', 'UK', 'NLP Developer'),
('Kasun Jayasinghe', 'kasun@example.com', '0700000008', 'Sri Lanka', 'Chatbot Developer'),
('Olivia Taylor', 'olivia@example.com', '0700000009', 'New Zealand', 'Computer Vision Engineer'),
('Daniel Martin', 'daniel@example.com', '0700000010', 'Germany', 'Deep Learning Engineer');


-- 5. Insert AI Skills

INSERT INTO dbo.AI_Skill
(SkillName, Description)
VALUES
('Python', 'Python programming'),
('Machine Learning', 'Developing ML models'),
('Data Analysis', 'Analyzing data'),
('Deep Learning', 'Developing neural networks'),
('Computer Vision', 'Image and video processing'),
('NLP', 'Natural language processing'),
('Chatbot Development', 'Developing AI chatbots'),
('Data Science', 'Extracting insights from data'),
('Generative AI', 'Generating AI content'),
('AI Research', 'Researching AI technologies');


-- 6. Insert Freelancer Skills

INSERT INTO dbo.Freelancer_Skill
(FreelancerID, SkillID, ExperienceYears)
VALUES
(1, 1, 3),
(1, 2, 2),
(2, 2, 3),
(2, 9, 1),
(3, 3, 4),
(4, 2, 5),
(4, 4, 3),
(5, 8, 3),
(6, 10, 4),
(7, 6, 2),
(8, 7, 3),
(9, 5, 4),
(10, 4, 5),
(10, 1, 3);


-- 7. User Defined Function

GO

CREATE FUNCTION dbo.GetTotalSkills
(@FreelancerID INT)
RETURNS INT
AS
BEGIN
    DECLARE @TotalSkills INT;

    SELECT @TotalSkills = COUNT(*)
    FROM dbo.Freelancer_Skill
    WHERE FreelancerID = @FreelancerID;

    RETURN @TotalSkills;
END;

GO


-- 8. Display Table Records

SELECT FreelancerID, FullName, Email,
       Phone, Country, Bio
FROM dbo.Freelancer;

SELECT * FROM dbo.AI_Skill;

SELECT * FROM dbo.Freelancer_Skill;


-- 9. Display Freelancers and Their Skills

SELECT Freelancer.FullName,
       AI_Skill.SkillName,
       Freelancer_Skill.ExperienceYears

FROM dbo.Freelancer

INNER JOIN dbo.Freelancer_Skill
ON Freelancer.FreelancerID =
   Freelancer_Skill.FreelancerID

INNER JOIN dbo.AI_Skill
ON Freelancer_Skill.SkillID =
   AI_Skill.SkillID;


-- 10. Test User Defined Function

SELECT dbo.GetTotalSkills(1) AS TotalSkills;


-- 11. Display Total Skills of Each Freelancer

SELECT FreelancerID,
       FullName,
       dbo.GetTotalSkills(FreelancerID) AS TotalSkills
FROM dbo.Freelancer;