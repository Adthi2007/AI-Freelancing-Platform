USE AIFreelanceDB;
GO
/* Supporting schema required by these modules. Existing tables are not overwritten.
   Review column names if your team's Project/Client schema already exists. */
IF COL_LENGTH('dbo.Freelancer','AccountStatus') IS NULL
 ALTER TABLE dbo.Freelancer ADD AccountStatus VARCHAR(20) NOT NULL CONSTRAINT DF_Freelancer_AccountStatus DEFAULT 'Active';
GO
IF OBJECT_ID('dbo.Client','U') IS NULL
CREATE TABLE dbo.Client (
 ClientID INT IDENTITY(1,1) PRIMARY KEY, FullName NVARCHAR(100) NOT NULL, Email NVARCHAR(100) NOT NULL UNIQUE,
 Phone VARCHAR(20), Country NVARCHAR(50), Bio NVARCHAR(500), PasswordHash VARCHAR(255), AccountStatus VARCHAR(20) NOT NULL DEFAULT 'Active',
 CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(), CONSTRAINT CK_Client_Status CHECK(AccountStatus IN ('Active','Suspended','Inactive')));
GO
IF OBJECT_ID('dbo.Project','U') IS NULL
CREATE TABLE dbo.Project (
 ProjectID INT IDENTITY(1,1) PRIMARY KEY, ProjectTitle NVARCHAR(200) NOT NULL, ClientID INT NOT NULL, FreelancerID INT NULL,
 ProjectDescription NVARCHAR(MAX), Budget DECIMAL(12,2) NOT NULL, ProjectStatus VARCHAR(20) NOT NULL DEFAULT 'Open',
 PaymentStatus VARCHAR(20) NOT NULL DEFAULT 'Unpaid', PaidAmount DECIMAL(12,2) NOT NULL DEFAULT 0, CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(), DueDate DATE NULL,
 CONSTRAINT FK_Project_Client FOREIGN KEY(ClientID) REFERENCES dbo.Client(ClientID), CONSTRAINT FK_Project_Freelancer FOREIGN KEY(FreelancerID) REFERENCES dbo.Freelancer(FreelancerID),
 CONSTRAINT CK_Project_Budget CHECK(Budget >= 0), CONSTRAINT CK_Project_Status CHECK(ProjectStatus IN ('Open','In Progress','Completed','Cancelled')));
GO
IF OBJECT_ID('dbo.Proposal','U') IS NULL
CREATE TABLE dbo.Proposal (
 ProposalID INT IDENTITY(1,1) PRIMARY KEY, ProjectID INT NOT NULL, FreelancerID INT NOT NULL, ProposedAmount DECIMAL(12,2) NOT NULL, ProposalStatus VARCHAR(20) NOT NULL DEFAULT 'Pending', SubmittedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
 CONSTRAINT FK_Proposal_Project FOREIGN KEY(ProjectID) REFERENCES dbo.Project(ProjectID), CONSTRAINT FK_Proposal_Freelancer FOREIGN KEY(FreelancerID) REFERENCES dbo.Freelancer(FreelancerID),
 CONSTRAINT CK_Proposal_Amount CHECK(ProposedAmount > 0), CONSTRAINT CK_Proposal_Status CHECK(ProposalStatus IN ('Pending','Accepted','Rejected','Withdrawn')));
GO
IF OBJECT_ID('dbo.ServiceCategory','U') IS NULL
CREATE TABLE dbo.ServiceCategory (
 CategoryID INT IDENTITY(1,1) PRIMARY KEY, CategoryName NVARCHAR(100) NOT NULL UNIQUE, CategoryType VARCHAR(20) NOT NULL DEFAULT 'Service', Description NVARCHAR(300), IsActive BIT NOT NULL DEFAULT 1, CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
 CONSTRAINT CK_Category_Type CHECK(CategoryType IN ('Service','AI Skill')));
GO
IF OBJECT_ID('dbo.AdminUser','U') IS NULL
CREATE TABLE dbo.AdminUser (
 AdminID INT IDENTITY(1,1) PRIMARY KEY, FullName NVARCHAR(100) NOT NULL, Email NVARCHAR(150) NOT NULL UNIQUE, PasswordHash VARCHAR(255) NOT NULL, AdminRole VARCHAR(30) NOT NULL DEFAULT 'Admin', IsActive BIT NOT NULL DEFAULT 1, CreatedAt DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME());
GO
