CREATE DATABASE AIFreelanceDB;
USE AIFreelanceDB;

CREATE TABLE Freelancer (
    FreelancerID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(100) NOT NULL,
    Email NVARCHAR(100) NOT NULL UNIQUE,
    Phone VARCHAR(20),
    Country NVARCHAR(50),
    Bio NVARCHAR(500),
    PasswordHash VARCHAR(255)
);

INSERT INTO Freelancer (FullName, Email, Phone, Country, Bio) VALUES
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

CREATE TABLE Client (
 ClientID INT IDENTITY(1001,1) PRIMARY KEY NOT NULL,
 FirstName NVARCHAR(100) NOT NULL,
 LastName NVARCHAR(100) NOT NULL,
 Email NVARCHAR(200) UNIQUE NOT NULL,
 ContactNo NVARCHAR(20) NOT NULL,
 Password NVARCHAR(255) NOT NULL,
 Address NVARCHAR(100) NOT NULL
); 

SELECT * FROM Client;

CREATE TABLE AI_Service (
 ServiceID INT PRIMARY KEY NOT NULL,
 ServiceName NVARCHAR(200) NOT NULL,
 Description NVARCHAR (250) NOT NULL,
 Category NVARCHAR(100) NOT NULL
);

INSERT INTO AI_Service (ServiceID,ServiceName,Description,Category) VALUES 
 (2001,'AI Chatbot Development','Develops intelligent chatbots that answer customer questions, 
 provide support and communicate with users automatically.','Chatbot AI'),

 (2002,'AI Image Generation','Creates unique images, illustrations and digital artwork based 
 on text descriptions provided by users.','Generative AI'),

 (2003,'AI Data Analytics','Analyses large amounts of data, identifies patterns and generates useful 
 insights to support business decisions.','Data Science'),

 (2004,'AI Speech Recognition','Converts spoken language into written text and helps businesses process 
 voice commands and audio recordings.','Speech AI'),

 (2005,'AI Content Generation','Generates high-quality written content such as blog posts, product descriptions,
 emails and social media captions.','Generative AI'),

 (2006,'AI Fraud Detection','Detects unusual transaction patterns and identifies 
 potentially fraudulent activities.','Predictive Analytics'),

 (2007,'AI Recommendation System','Suggests products, services or content 
 based on users interests and preferences.','Machine Learning'),

 (2008,'AI Facial Recognition','Identifies and verifies human faces in images and videos
 for security and authentication applications.','Computer Vision'),

 (2009,'AI Language Translation','Translates text between different languages while maintaining the original meaning.','Natural Language Processing'),

 (2010,'AI Video Generation','Creates videos from text prompts, images or scripts for marketing and educational purposes.','Generative AI');

SELECT * FROM AI_Service;

CREATE TABLE Freelancer_Service (
 FSID INT IDENTITY(3001,1) PRIMARY KEY NOT NULL,
 FreelancerID INT NOT NULL,
 ServiceID INT NOT NULL,
 Description NVARCHAR(250) NOT NULL,
 Price DECIMAL (10,2) NOT NULL,
 
 FOREIGN KEY (FreelancerID) REFERENCES Freelancer (FreelancerID),
 FOREIGN KEY (ServiceID) REFERENCES AI_Service (ServiceID)
); 


CREATE VIEW vw_FreelancerAIServices AS
SELECT
    FS.FSID,
    FS.FreelancerID,
    A.ServiceName,
    A.Category,
    FS.Description,
    FS.Price
FROM Freelancer_Service FS
INNER JOIN AI_Service A
ON FS.ServiceID = A.ServiceID;

SELECT * FROM vw_FreelancerAIServices;
