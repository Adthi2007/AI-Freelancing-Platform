USE [master]
GO
CREATE DATABASE [AIFreelanceDB]
GO
USE [AIFreelanceDB]
GO

/****** Object:  Table [dbo].[AI_Service]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[AI_Service](
	[ServiceID] [int] NOT NULL,
	[ServiceName] [nvarchar](200) NOT NULL,
	[Description] [nvarchar](250) NOT NULL,
	[Category] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ServiceID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Freelancer_Service]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Freelancer_Service](
	[FSID] [int] IDENTITY(3001,1) NOT NULL,
	[FreelancerID] [int] NOT NULL,
	[ServiceID] [int] NOT NULL,
	[Description] [nvarchar](250) NOT NULL,
	[Price] [decimal](10, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[FSID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  View [dbo].[vw_FreelancerAIServices]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE VIEW [dbo].[vw_FreelancerAIServices] AS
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

GO

/****** Object:  Table [dbo].[Client]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Client](
	[ClientID] [int] IDENTITY(1001,1) NOT NULL,
	[FirstName] [nvarchar](100) NOT NULL,
	[LastName] [nvarchar](100) NOT NULL,
	[Email] [nvarchar](200) NOT NULL,
	[ContactNo] [nvarchar](20) NOT NULL,
	[Password] [nvarchar](255) NOT NULL,
	[Address] [nvarchar](100) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ClientID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Project]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Project](
	[ProjectID] [int] IDENTITY(1,1) NOT NULL,
	[ClientID] [int] NOT NULL,
	[ProjectTitle] [nvarchar](150) NOT NULL,
	[ProjectDescription] [nvarchar](max) NOT NULL,
	[Budget] [decimal](10, 2) NOT NULL,
	[Deadline] [date] NOT NULL,
	[ProjectStatus] [nvarchar](30) NULL,
	[CreatedDate] [datetime] NULL,
	[PaymentStatus] [varchar](20) NOT NULL,
	[PaidAmount] [decimal](12, 2) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ProjectID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Proposal]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Proposal](
	[ProposalID] [int] IDENTITY(1,1) NOT NULL,
	[ProjectID] [int] NOT NULL,
	[FreelancerID] [int] NOT NULL,
	[ProposedBudget] [decimal](10, 2) NOT NULL,
	[CoverLetter] [nvarchar](1000) NOT NULL,
	[Status] [nvarchar](20) NULL,
	[SubmittedDate] [datetime] NULL,
PRIMARY KEY CLUSTERED 
(
	[ProposalID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Project_Assignment]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Project_Assignment](
	[AssignmentID] [int] IDENTITY(1,1) NOT NULL,
	[ProposalID] [int] NOT NULL,
	[ProjectID] [int] NOT NULL,
	[FreelancerID] [int] NOT NULL,
	[AssignedDate] [datetime] NULL,
	[Status] [nvarchar](20) NULL,
PRIMARY KEY CLUSTERED 
(
	[AssignmentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Freelancer]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Freelancer](
	[FreelancerID] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[Email] [nvarchar](100) NOT NULL,
	[Phone] [varchar](20) NULL,
	[Country] [nvarchar](50) NULL,
	[Bio] [nvarchar](500) NULL,
	[PasswordHash] [varchar](255) NULL,
	[AccountStatus] [varchar](20) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[FreelancerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  View [dbo].[vw_AdminProjectReport]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE   VIEW [dbo].[vw_AdminProjectReport] AS
SELECT p.ProjectID, p.ProjectTitle,
p.ProjectStatus, p.PaymentStatus,
p.Budget, p.PaidAmount,
p.CreatedDate AS CreatedAt,
p.Deadline AS DueDate,
c.ClientID, CONCAT(c.FirstName, ' ', c.LastName) AS ClientName,
c.Email AS ClientEmail,
f.FreelancerID,
f.FullName AS FreelancerName,
f.Email AS FreelancerEmail,
(SELECT COUNT(*) FROM dbo.Proposal q
WHERE q.ProjectID = p.ProjectID) AS ProposalCount
FROM dbo.Project p
JOIN dbo.Client c ON c.ClientID = p.ClientID
LEFT JOIN dbo.Project_Assignment a
ON a.ProjectID = p.ProjectID
LEFT JOIN dbo.Freelancer f
ON f.FreelancerID = a.FreelancerID;

GO

/****** Object:  Table [dbo].[AdminUser]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[AdminUser](
	[AdminID] [int] IDENTITY(1,1) NOT NULL,
	[FullName] [nvarchar](100) NOT NULL,
	[Email] [nvarchar](150) NOT NULL,
	[PasswordHash] [varchar](255) NOT NULL,
	[AdminRole] [varchar](30) NOT NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[AdminID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[AI_Skill]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[AI_Skill](
	[SkillID] [int] IDENTITY(1,1) NOT NULL,
	[SkillName] [nvarchar](100) NOT NULL,
	[Description] [nvarchar](250) NULL,
PRIMARY KEY CLUSTERED 
(
	[SkillID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Freelancer_Skill]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Freelancer_Skill](
	[FreelancerID] [int] NOT NULL,
	[SkillID] [int] NOT NULL,
	[ExperienceYears] [int] NULL,
PRIMARY KEY CLUSTERED 
(
	[FreelancerID] ASC,
	[SkillID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Payment]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Payment](
	[PaymentID] [int] IDENTITY(1,1) NOT NULL,
	[ProjectID] [int] NOT NULL,
	[ClientID] [int] NOT NULL,
	[FreelancerID] [int] NOT NULL,
	[Amount] [decimal](12, 2) NOT NULL,
	[PaymentMethod] [nvarchar](50) NOT NULL,
	[PaymentStatus] [varchar](20) NOT NULL,
	[PaymentDate] [datetime2](7) NOT NULL,
	[TransactionReference] [nvarchar](100) NULL,
PRIMARY KEY CLUSTERED 
(
	[PaymentID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Project_Requirement]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Project_Requirement](
	[RequirementID] [int] IDENTITY(1,1) NOT NULL,
	[ProjectID] [int] NOT NULL,
	[SkillID] [int] NOT NULL,
	[RequiredLevel] [nvarchar](50) NULL,
	[Description] [nvarchar](255) NULL,
PRIMARY KEY CLUSTERED 
(
	[RequirementID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[Review]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[Review](
	[ReviewID] [int] IDENTITY(1,1) NOT NULL,
	[ProjectID] [int] NOT NULL,
	[ReviewerType] [varchar](10) NOT NULL,
	[ReviewerID] [int] NOT NULL,
	[RevieweeType] [varchar](10) NOT NULL,
	[RevieweeID] [int] NOT NULL,
	[Rating] [int] NOT NULL,
	[Comment] [nvarchar](1000) NULL,
	[ReviewDate] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[ReviewID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  Table [dbo].[ServiceCategory]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TABLE [dbo].[ServiceCategory](
	[CategoryID] [int] IDENTITY(1,1) NOT NULL,
	[CategoryName] [nvarchar](100) NOT NULL,
	[CategoryType] [varchar](20) NOT NULL,
	[Description] [nvarchar](300) NULL,
	[IsActive] [bit] NOT NULL,
	[CreatedAt] [datetime2](7) NOT NULL,
PRIMARY KEY CLUSTERED 
(
	[CategoryID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, IGNORE_DUP_KEY = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]
) ON [PRIMARY]

GO

/****** Object:  UserDefinedFunction [dbo].[GetProjectPaidAmount]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE   FUNCTION [dbo].[GetProjectPaidAmount](@ProjectID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
 DECLARE @Total DECIMAL(12,2);
 SELECT @Total=COALESCE(SUM(Amount),0) FROM dbo.Payment WHERE ProjectID=@ProjectID AND PaymentStatus='Completed';
 RETURN COALESCE(@Total,0);
END;

GO

/****** Object:  UserDefinedFunction [dbo].[GetTotalSkills]    Script Date: 12/5/2026 7:10:24 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE FUNCTION [dbo].[GetTotalSkills]
(@FreelancerID INT)
RETURNS INT
AS
BEGIN
    DECLARE @TotalSkills INT;

    SELECT @TotalSkills = COUNT(*)
    FROM Freelancer_Skill
    WHERE FreelancerID = @FreelancerID;

    RETURN @TotalSkills;
END;

GO

SET IDENTITY_INSERT [dbo].[AdminUser] ON 

INSERT [dbo].[AdminUser] ([AdminID], [FullName], [Email], [PasswordHash], [AdminRole], [IsActive], [CreatedAt]) VALUES (1, N'adithi uwasara', N'adi@gmail.com', N'$2y$10$gTi6Tfxgvt9ePRFJToJFeeai5lE2tyLPQI1nf9aAe0FGSgwRa.1Sm', N'Admin', 1, CAST(N'2026-12-01T19:41:34.0434745' AS DateTime2))
INSERT [dbo].[AdminUser] ([AdminID], [FullName], [Email], [PasswordHash], [AdminRole], [IsActive], [CreatedAt]) VALUES (2, N'OMA GAMAGE', N'oma@gmail.com', N'$2y$10$MJ3dhExBcCgY/VhuD4GsxONTTNelRwZNM4z4DQiHAeZN4TfIjP/HO', N'Admin', 1, CAST(N'2026-12-04T19:23:41.6831713' AS DateTime2))
INSERT [dbo].[AdminUser] ([AdminID], [FullName], [Email], [PasswordHash], [AdminRole], [IsActive], [CreatedAt]) VALUES (3, N'adi wick', N'adh@gmail.com', N'$2y$10$YY8hLnShYBnbcrmaPx22eORvfAY6t.l9.t7Ggbsrh1HagRiJpLCQm', N'Admin', 1, CAST(N'2026-12-04T19:25:38.9550193' AS DateTime2))
SET IDENTITY_INSERT [dbo].[AdminUser] OFF

GO

INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2001, N'AI Chatbot Development', N'Develops intelligent chatbots that answer customer questions, 
 provide support and communicate with users automatically.', N'Chatbot AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2002, N'AI Image Generation', N'Creates unique images, illustrations and digital artwork based 
 on text descriptions provided by users.', N'Generative AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2003, N'AI Data Analytics', N'Analyses large amounts of data, identifies patterns and generates useful 
 insights to support business decisions.', N'Data Science')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2004, N'AI Speech Recognition', N'Converts spoken language into written text and helps businesses process 
 voice commands and audio recordings.', N'Speech AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2005, N'AI Content Generation', N'Generates high-quality written content such as blog posts, product descriptions,
 emails and social media captions.', N'Generative AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2006, N'AI Fraud Detection', N'Detects unusual transaction patterns and identifies 
 potentially fraudulent activities.', N'Predictive Analytics')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2007, N'AI Recommendation System', N'Suggests products, services or content 
 based on users interests and preferences.', N'Machine Learning')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2008, N'AI Facial Recognition', N'Identifies and verifies human faces in images and videos
 for security and authentication applications.', N'Computer Vision')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2009, N'AI Language Translation', N'Translates text between different languages while maintaining the original meaning.', N'Natural Language Processing')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2010, N'AI Video Generation', N'Creates videos from text prompts, images or scripts for marketing and educational purposes.', N'Generative AI')

GO

SET IDENTITY_INSERT [dbo].[AI_Skill] ON 

INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (1, N'Python', N'Python programming')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (2, N'Machine Learning', N'Developing ML models')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (3, N'Data Analysis', N'Analyzing data')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (4, N'Deep Learning', N'Developing neural networks')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (5, N'Computer Vision', N'Image and video processing')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (6, N'NLP', N'Natural language processing')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (7, N'Chatbot Development', N'Developing AI chatbots')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (8, N'Data Science', N'Extracting insights from data')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (9, N'Generative AI', N'Generating AI content')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (10, N'AI Research', N'Researching AI technologies')
SET IDENTITY_INSERT [dbo].[AI_Skill] OFF

GO

SET IDENTITY_INSERT [dbo].[Client] ON 

INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1001, N'Kamal', N'Perera', N'kamal@example.com', N'0700000101', N'TEST_ONLY', N'Colombo')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1002, N'Nimali', N'Silva', N'nimali@example.com', N'0700000102', N'TEST_ONLY', N'Galle')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1003, N'Kasun', N'Fernando', N'kasun.client@example.com', N'0700000103', N'TEST_ONLY', N'Kandy')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1004, N'Amaya', N'Dias', N'amaya.client@example.com', N'0700000104', N'TEST_ONLY', N'Matara')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1005, N'Sahan', N'Bandara', N'sahan@example.com', N'0700000105', N'TEST_ONLY', N'Kurunegala')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1006, N'Tharushi', N'Perera', N'tharushi@example.com', N'0700000106', N'TEST_ONLY', N'Negombo')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1007, N'Naveen', N'Rathnayake', N'naveen@example.com', N'0700000107', N'TEST_ONLY', N'Anuradhapura')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1008, N'Ishara', N'De Silva', N'ishara@example.com', N'0700000108', N'TEST_ONLY', N'Homagama')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1009, N'Dinuka', N'Jayasinghe', N'dinuka@example.com', N'0700000109', N'TEST_ONLY', N'Gampaha')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1010, N'Kavindi', N'Wijesinghe', N'kavindi.client@example.com', N'0700000110', N'TEST_ONLY', N'Kalutara')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1011, N'adithi', N'wickramasekara', N'adi@gmail.com', N'0774298732', N'$2y$10$uXzJ87sSQJ5civkAw9y8devtvqLhlC4x3GXOwlr7TTb4.P59rRKKm', N'Kandy')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1012, N'Test', N'testing', N'testclient2026@example.com', N'0771234567', N'$2y$10$BA8m0tlD0V0Xn8uubAJnreaGO0WPbFCtFMP7gq8E7yFhZa9W6gB7K', N'Colombo')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1013, N'oma', N'perera', N'omy@gmail.com', N'0786546789', N'$2y$10$u9FV30rJ0CVpFm3hw/ykXuJqORlURU8dCRZ4HqI6Iyf8zeJnxnJ56', N'Kandy')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1014, N'adhh', N'wick', N'wick@gmail.com', N'0474561445', N'$2y$10$YsWXdNpwW9NzrnZiL21v6.9kJKeATqm2QGTPbsLZEoPpZygmkdSAW', N'kandy')
INSERT [dbo].[Client] ([ClientID], [FirstName], [LastName], [Email], [ContactNo], [Password], [Address]) VALUES (1015, N'saha', N'not', N'saha@gmail.com', N'0478889654', N'$2y$10$yxR0CCR0.amX/sMh7W1Aw.T6SNH3SqMxA.XD92GwNpps0LFYVxD4G', N'kandy')
SET IDENTITY_INSERT [dbo].[Client] OFF

GO

SET IDENTITY_INSERT [dbo].[Freelancer] ON 

INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (1, N'Nimal Perera', N'nimal@example.com', N'0700000001', N'Sri Lanka', N'Senior Python Developer', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (2, N'Amaya Silva', N'amaya@example.com', N'0700000002', N'Sri Lanka', N'AI Developer', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (3, N'Sarah Smith', N'sarah@example.com', N'0700000003', N'Australia', N'Data Analyst', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (4, N'John Brown', N'john@example.com', N'0700000004', N'USA', N'Machine Learning Engineer', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (5, N'Kavindi Fernando', N'kavindi@example.com', N'0700000005', N'Sri Lanka', N'Data Scientist', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (6, N'David Lee', N'david@example.com', N'0700000006', N'Canada', N'AI Researcher', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (7, N'Emma Wilson', N'emma@example.com', N'0700000007', N'UK', N'NLP Developer', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (8, N'Kasun Jayasinghe', N'kasun@example.com', N'0700000008', N'Sri Lanka', N'Chatbot Developer', NULL, N'Inactive')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (9, N'Olivia Taylor', N'olivia@example.com', N'0700000009', N'New Zealand', N'Computer Vision Engineer', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (10, N'Daniel Martin', N'daniel@example.com', N'0700000010', N'Germany', N'Deep Learning Engineer', NULL, N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (16, N'adithi uwasara', N'adi@gmail.com', N'0776543267', N'Sri lanka', N'AI and Python lopment', N'$2y$10$WbUA/7NvOBw.TZLqMeLMpuKwm1C4VeYU8ER2mq7dpDeA5vfAs9yMK', N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (17, N'jana wickramasekara ', N'jana@gmail.com', N'0876565589', N'UK', N'Ai developer', N'$2y$10$mfQAfyoCpYQ5MwmdaNRyree0Q5QCw/0lHxvdcBUK5gg.dAKmhp41q', N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (18, N'oma perera', N'oma@gmail.com', N'0773456278', N'Sri lanka', N'python developer', N'$2y$10$3GgA5tvVu9Ibc9ACLEZ7L.QoRrJx1CuXeWfFfkefpCwHk2.dIjZb.', N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (19, N'sana gamage', N'sana@gmail.com', N'0765432345', N'Sri lanka', N'Senior developer', N'$2y$10$SbObkL4SADuBAoLYtPeZfe5zZ8ecfKYZE//OGSErvJJ/J07ID2Brq', N'Active')
INSERT [dbo].[Freelancer] ([FreelancerID], [FullName], [Email], [Phone], [Country], [Bio], [PasswordHash], [AccountStatus]) VALUES (20, N'seni gamage', N'seni@gmail.com', N'0987657893', N'UK', N'Senior developer', N'$2y$10$N0l5pZiecKbXCLoFNUiqz.tqBTLXvfT3mbS7QwIPhpsaFSNhJQQYK', N'Active')
SET IDENTITY_INSERT [dbo].[Freelancer] OFF

GO

INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (1, 1, 3)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (1, 2, 2)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (2, 2, 3)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (2, 9, 1)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (3, 3, 4)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (4, 2, 5)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (4, 4, 3)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (5, 8, 3)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (6, 10, 4)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (7, 6, 2)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (8, 7, 3)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (9, 5, 4)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (10, 1, 3)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (10, 4, 5)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (16, 7, 2)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (16, 10, 4)
INSERT [dbo].[Freelancer_Skill] ([FreelancerID], [SkillID], [ExperienceYears]) VALUES (20, 6, 3)

GO

SET IDENTITY_INSERT [dbo].[Payment] ON 

INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (1, 1, 1001, 1, CAST(50000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:06:33.7866874' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (2, 2, 1002, 2, CAST(75000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (3, 3, 1003, 3, CAST(100000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (4, 4, 1004, 4, CAST(45000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (5, 5, 1005, 5, CAST(120000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (6, 6, 1006, 6, CAST(85000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (7, 7, 1007, 7, CAST(90000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (8, 8, 1008, 8, CAST(60000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (9, 9, 1009, 9, CAST(110000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
INSERT [dbo].[Payment] ([PaymentID], [ProjectID], [ClientID], [FreelancerID], [Amount], [PaymentMethod], [PaymentStatus], [PaymentDate], [TransactionReference]) VALUES (10, 10, 1010, 10, CAST(70000.00 AS Decimal(12, 2)), N'Bank Transfer', N'Completed', CAST(N'2026-12-01T17:07:48.0709770' AS DateTime2), NULL)
SET IDENTITY_INSERT [dbo].[Payment] OFF

GO

SET IDENTITY_INSERT [dbo].[Project] ON 

INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (1, 1001, N'AI Chatbot Development', N'Develop an AI chatbot for customer support.', CAST(50000.00 AS Decimal(10, 2)), CAST(N'2026-12-15' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(50000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (2, 1002, N'Website Development', N'Create a responsive business website.', CAST(75000.00 AS Decimal(10, 2)), CAST(N'2026-12-20' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(75000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (3, 1003, N'Image Recognition System', N'Build an AI system to recognize images.', CAST(100000.00 AS Decimal(10, 2)), CAST(N'2027-01-10' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(100000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (4, 1004, N'Data Analysis Project', N'Analyze sales data and generate reports.', CAST(45000.00 AS Decimal(10, 2)), CAST(N'2026-12-30' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(45000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (5, 1005, N'Mobile App Development', N'Develop a mobile application for students.', CAST(120000.00 AS Decimal(10, 2)), CAST(N'2027-01-20' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(120000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (6, 1006, N'AI Resume Screening', N'Create an AI-based resume screening system.', CAST(85000.00 AS Decimal(10, 2)), CAST(N'2027-01-15' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(85000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (7, 1007, N'E-commerce Website', N'Build an online shopping platform.', CAST(90000.00 AS Decimal(10, 2)), CAST(N'2027-02-01' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(90000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (8, 1008, N'Sentiment Analysis', N'Develop a system to analyze customer reviews.', CAST(60000.00 AS Decimal(10, 2)), CAST(N'2027-01-25' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(60000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (9, 1009, N'AI Voice Assistant', N'Create a voice assistant using AI technology.', CAST(110000.00 AS Decimal(10, 2)), CAST(N'2027-02-10' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(110000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (10, 1010, N'Recommendation System', N'Develop a product recommendation system.', CAST(70000.00 AS Decimal(10, 2)), CAST(N'2027-02-15' AS Date), N'In Progress', CAST(N'2026-12-01T22:04:17.833' AS DateTime), N'Paid', CAST(70000.00 AS Decimal(12, 2)))
INSERT [dbo].[Project] ([ProjectID], [ClientID], [ProjectTitle], [ProjectDescription], [Budget], [Deadline], [ProjectStatus], [CreatedDate], [PaymentStatus], [PaidAmount]) VALUES (12, 1003, N'Python developer', N'hsw xhd xdn x', CAST(46789.00 AS Decimal(10, 2)), CAST(N'7848-09-04' AS Date), N'In Progress', CAST(N'2026-12-05T00:43:23.343' AS DateTime), N'Unpaid', CAST(0.00 AS Decimal(12, 2)))
SET IDENTITY_INSERT [dbo].[Project] OFF

GO

SET IDENTITY_INSERT [dbo].[Project_Assignment] ON 

INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (1, 1, 1, 1, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (2, 2, 2, 2, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (3, 3, 3, 3, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (4, 4, 4, 4, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (5, 5, 5, 5, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (6, 6, 6, 6, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (7, 7, 7, 7, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (8, 8, 8, 8, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (9, 9, 9, 9, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
INSERT [dbo].[Project_Assignment] ([AssignmentID], [ProposalID], [ProjectID], [FreelancerID], [AssignedDate], [Status]) VALUES (10, 10, 10, 10, CAST(N'2026-12-01T22:09:20.693' AS DateTime), N'Assigned')
SET IDENTITY_INSERT [dbo].[Project_Assignment] OFF

GO

INSERT INTO [dbo].[Freelancer_Service] ([FreelancerID], [ServiceID], [Description], [Price]) VALUES
(1, 2001, N'Professional AI chatbot development', 45000.00),
(2, 2002, N'Custom AI image generation services', 35000.00),
(3, 2003, N'Data analysis and visualization services', 40000.00),
(4, 2004, N'AI speech recognition development', 50000.00),
(5, 2005, N'AI content generation services', 30000.00),
(6, 2006, N'AI fraud detection system development', 60000.00),
(7, 2007, N'Machine learning recommendation systems', 55000.00),
(8, 2008, N'AI facial recognition solutions', 65000.00),
(9, 2009, N'AI language translation services', 25000.00),
(10, 2010, N'AI video generation services', 70000.00);

GO
	
SET IDENTITY_INSERT [dbo].[Project_Requirement] ON 

INSERT [dbo].[Project_Requirement] ([RequirementID], [ProjectID], [SkillID], [RequiredLevel], [Description]) VALUES (1, 12, 4, N'Intermediate', N'Required skill for Python developer')
SET IDENTITY_INSERT [dbo].[Project_Requirement] OFF

GO

SET IDENTITY_INSERT [dbo].[Proposal] ON 

INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (1, 1, 1, CAST(45000.00 AS Decimal(10, 2)), N'AI chatbot development experience.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (2, 2, 2, CAST(48000.00 AS Decimal(10, 2)), N'Experienced in AI development.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (3, 3, 3, CAST(55000.00 AS Decimal(10, 2)), N'Strong machine learning skills.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (4, 4, 4, CAST(52000.00 AS Decimal(10, 2)), N'I can complete this project.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (5, 5, 5, CAST(60000.00 AS Decimal(10, 2)), N'Experienced in Python and AI.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (6, 6, 6, CAST(58000.00 AS Decimal(10, 2)), N'Skilled in AI model development.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (7, 7, 7, CAST(40000.00 AS Decimal(10, 2)), N'I can develop an AI solution.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (8, 8, 8, CAST(42000.00 AS Decimal(10, 2)), N'Experienced in data analysis.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (9, 9, 9, CAST(65000.00 AS Decimal(10, 2)), N'Experienced in AI projects.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (10, 10, 10, CAST(62000.00 AS Decimal(10, 2)), N'Experienced in deep learning.', N'Accepted', CAST(N'2026-12-01T22:08:46.853' AS DateTime))
INSERT [dbo].[Proposal] ([ProposalID], [ProjectID], [FreelancerID], [ProposedBudget], [CoverLetter], [Status], [SubmittedDate]) VALUES (11, 4, 2, CAST(89000.00 AS Decimal(10, 2)), N'ns ebxd edenxd', N'Rejected', CAST(N'2026-12-05T00:48:03.907' AS DateTime))
SET IDENTITY_INSERT [dbo].[Proposal] OFF

GO

SET IDENTITY_INSERT [dbo].[Review] ON 

INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (1, 1, N'Client', 1001, N'Freelancer', 1, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (2, 2, N'Client', 1002, N'Freelancer', 2, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (3, 3, N'Client', 1003, N'Freelancer', 3, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (4, 4, N'Client', 1004, N'Freelancer', 4, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (5, 5, N'Client', 1005, N'Freelancer', 5, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (6, 6, N'Client', 1006, N'Freelancer', 6, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (7, 7, N'Client', 1007, N'Freelancer', 7, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (8, 8, N'Client', 1008, N'Freelancer', 8, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (9, 9, N'Client', 1009, N'Freelancer', 9, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
INSERT [dbo].[Review] ([ReviewID], [ProjectID], [ReviewerType], [ReviewerID], [RevieweeType], [RevieweeID], [Rating], [Comment], [ReviewDate]) VALUES (10, 10, N'Client', 1010, N'Freelancer', 10, 5, N'Good service', CAST(N'2026-12-01T17:08:53.7949585' AS DateTime2))
SET IDENTITY_INSERT [dbo].[Review] OFF

GO

SET IDENTITY_INSERT [dbo].[ServiceCategory] ON 

INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (1, N'Machine Learning', N'AI Skill', N'Machine learning and model development', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (2, N'Data Analysis', N'AI Skill', N'Data analytics and visualization', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (3, N'Web Development', N'Service', N'Website and application development', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (4, N'AI Chatbot', N'Service', N'Conversational AI solutions', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
SET IDENTITY_INSERT [dbo].[ServiceCategory] OFF

GO

SET ANSI_PADDING ON

GO

/****** Object:  Index [UQ__AdminUse__A9D10534ABED5BA4]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[AdminUser] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

SET ANSI_PADDING ON

GO

/****** Object:  Index [UQ__AI_Skill__B63C6571D6FF52F9]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[AI_Skill] ADD UNIQUE NONCLUSTERED 
(
	[SkillName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

SET ANSI_PADDING ON

GO

/****** Object:  Index [UQ__Client__A9D10534B9CA908A]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[Client] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

SET ANSI_PADDING ON

GO

/****** Object:  Index [UQ__Freelanc__A9D1053474ADCC3A]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[Freelancer] ADD UNIQUE NONCLUSTERED 
(
	[Email] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

/****** Object:  Index [UQ__Project___6F39E10152051ED4]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[Project_Assignment] ADD UNIQUE NONCLUSTERED 
(
	[ProposalID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

/****** Object:  Index [UQ__Project___761ABED1E63A8CFA]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[Project_Assignment] ADD UNIQUE NONCLUSTERED 
(
	[ProjectID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

/****** Object:  Index [UQ_Project_Freelancer]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[Proposal] ADD  CONSTRAINT [UQ_Project_Freelancer] UNIQUE NONCLUSTERED 
(
	[ProjectID] ASC,
	[FreelancerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

SET ANSI_PADDING ON

GO

/****** Object:  Index [UQ_Review_ProjectReviewer]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[Review] ADD  CONSTRAINT [UQ_Review_ProjectReviewer] UNIQUE NONCLUSTERED 
(
	[ProjectID] ASC,
	[ReviewerType] ASC,
	[ReviewerID] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

SET ANSI_PADDING ON

GO

/****** Object:  Index [UQ__ServiceC__8517B2E09A584DE1]    Script Date: 12/5/2026 7:10:25 PM ******/
ALTER TABLE [dbo].[ServiceCategory] ADD UNIQUE NONCLUSTERED 
(
	[CategoryName] ASC
)WITH (PAD_INDEX = OFF, STATISTICS_NORECOMPUTE = OFF, SORT_IN_TEMPDB = OFF, IGNORE_DUP_KEY = OFF, ONLINE = OFF, ALLOW_ROW_LOCKS = ON, ALLOW_PAGE_LOCKS = ON) ON [PRIMARY]

GO

ALTER TABLE [dbo].[AdminUser] ADD  DEFAULT ('Admin') FOR [AdminRole]

GO

ALTER TABLE [dbo].[AdminUser] ADD  DEFAULT ((1)) FOR [IsActive]

GO

ALTER TABLE [dbo].[AdminUser] ADD  DEFAULT (sysutcdatetime()) FOR [CreatedAt]

GO

ALTER TABLE [dbo].[Freelancer] ADD  CONSTRAINT [DF_Freelancer_AccountStatus]  DEFAULT ('Active') FOR [AccountStatus]

GO

ALTER TABLE [dbo].[Payment] ADD  DEFAULT ('Pending') FOR [PaymentStatus]

GO

ALTER TABLE [dbo].[Payment] ADD  DEFAULT (sysutcdatetime()) FOR [PaymentDate]

GO

ALTER TABLE [dbo].[Project] ADD  DEFAULT ('Open') FOR [ProjectStatus]

GO

ALTER TABLE [dbo].[Project] ADD  DEFAULT (getdate()) FOR [CreatedDate]

GO

ALTER TABLE [dbo].[Project] ADD  DEFAULT ('Unpaid') FOR [PaymentStatus]

GO

ALTER TABLE [dbo].[Project] ADD  DEFAULT ((0)) FOR [PaidAmount]

GO

ALTER TABLE [dbo].[Project_Assignment] ADD  DEFAULT (getdate()) FOR [AssignedDate]

GO

ALTER TABLE [dbo].[Project_Assignment] ADD  DEFAULT ('Assigned') FOR [Status]

GO

ALTER TABLE [dbo].[Proposal] ADD  DEFAULT ('Pending') FOR [Status]

GO

ALTER TABLE [dbo].[Proposal] ADD  DEFAULT (getdate()) FOR [SubmittedDate]

GO

ALTER TABLE [dbo].[Review] ADD  DEFAULT (sysutcdatetime()) FOR [ReviewDate]

GO

ALTER TABLE [dbo].[ServiceCategory] ADD  DEFAULT ('Service') FOR [CategoryType]

GO

ALTER TABLE [dbo].[ServiceCategory] ADD  DEFAULT ((1)) FOR [IsActive]

GO

ALTER TABLE [dbo].[ServiceCategory] ADD  DEFAULT (sysutcdatetime()) FOR [CreatedAt]

GO

ALTER TABLE [dbo].[Freelancer_Service]  WITH CHECK ADD FOREIGN KEY([FreelancerID])
REFERENCES [dbo].[Freelancer] ([FreelancerID])

GO

ALTER TABLE [dbo].[Freelancer_Service]  WITH CHECK ADD FOREIGN KEY([ServiceID])
REFERENCES [dbo].[AI_Service] ([ServiceID])

GO

ALTER TABLE [dbo].[Freelancer_Skill]  WITH CHECK ADD FOREIGN KEY([FreelancerID])
REFERENCES [dbo].[Freelancer] ([FreelancerID])

GO

ALTER TABLE [dbo].[Freelancer_Skill]  WITH CHECK ADD FOREIGN KEY([SkillID])
REFERENCES [dbo].[AI_Skill] ([SkillID])

GO

ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [FK_Payment_Client] FOREIGN KEY([ClientID])
REFERENCES [dbo].[Client] ([ClientID])

GO

ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [FK_Payment_Client]

GO

ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [FK_Payment_Freelancer] FOREIGN KEY([FreelancerID])
REFERENCES [dbo].[Freelancer] ([FreelancerID])

GO

ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [FK_Payment_Freelancer]

GO

ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [FK_Payment_Project] FOREIGN KEY([ProjectID])
REFERENCES [dbo].[Project] ([ProjectID])

GO

ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [FK_Payment_Project]

GO

ALTER TABLE [dbo].[Project]  WITH CHECK ADD FOREIGN KEY([ClientID])
REFERENCES [dbo].[Client] ([ClientID])

GO

ALTER TABLE [dbo].[Project_Assignment]  WITH CHECK ADD FOREIGN KEY([FreelancerID])
REFERENCES [dbo].[Freelancer] ([FreelancerID])

GO

ALTER TABLE [dbo].[Project_Assignment]  WITH CHECK ADD FOREIGN KEY([ProjectID])
REFERENCES [dbo].[Project] ([ProjectID])

GO

ALTER TABLE [dbo].[Project_Assignment]  WITH CHECK ADD FOREIGN KEY([ProposalID])
REFERENCES [dbo].[Proposal] ([ProposalID])

GO

ALTER TABLE [dbo].[Project_Requirement]  WITH CHECK ADD FOREIGN KEY([ProjectID])
REFERENCES [dbo].[Project] ([ProjectID])

GO

ALTER TABLE [dbo].[Project_Requirement]  WITH CHECK ADD FOREIGN KEY([SkillID])
REFERENCES [dbo].[AI_Skill] ([SkillID])

GO

ALTER TABLE [dbo].[Proposal]  WITH CHECK ADD FOREIGN KEY([FreelancerID])
REFERENCES [dbo].[Freelancer] ([FreelancerID])

GO

ALTER TABLE [dbo].[Proposal]  WITH CHECK ADD FOREIGN KEY([ProjectID])
REFERENCES [dbo].[Project] ([ProjectID])

GO

ALTER TABLE [dbo].[Review]  WITH CHECK ADD  CONSTRAINT [FK_Review_Project] FOREIGN KEY([ProjectID])
REFERENCES [dbo].[Project] ([ProjectID])

GO

ALTER TABLE [dbo].[Review] CHECK CONSTRAINT [FK_Review_Project]

GO

ALTER TABLE [dbo].[Freelancer_Skill]  WITH CHECK ADD  CONSTRAINT [CHK_ExperienceYears] CHECK  (([ExperienceYears]>=(0)))

GO

ALTER TABLE [dbo].[Freelancer_Skill] CHECK CONSTRAINT [CHK_ExperienceYears]

GO

ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [CK_Payment_Amount] CHECK  (([Amount]>(0)))

GO

ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [CK_Payment_Amount]

GO

ALTER TABLE [dbo].[Payment]  WITH CHECK ADD  CONSTRAINT [CK_Payment_Status] CHECK  (([PaymentStatus]='Refunded' OR [PaymentStatus]='Failed' OR [PaymentStatus]='Completed' OR [PaymentStatus]='Pending'))

GO

ALTER TABLE [dbo].[Payment] CHECK CONSTRAINT [CK_Payment_Status]

GO

ALTER TABLE [dbo].[Project_Assignment]  WITH CHECK ADD CHECK  (([Status]='Cancelled' OR [Status]='Completed' OR [Status]='Assigned'))

GO

ALTER TABLE [dbo].[Proposal]  WITH CHECK ADD CHECK  (([ProposedBudget]>(0)))

GO

ALTER TABLE [dbo].[Proposal]  WITH CHECK ADD CHECK  (([Status]='Rejected' OR [Status]='Accepted' OR [Status]='Pending'))

GO

ALTER TABLE [dbo].[Review]  WITH CHECK ADD  CONSTRAINT [CK_Review_NoSelf] CHECK  (([ReviewerType]<>[RevieweeType] OR [ReviewerID]<>[RevieweeID]))

GO

ALTER TABLE [dbo].[Review] CHECK CONSTRAINT [CK_Review_NoSelf]

GO

ALTER TABLE [dbo].[Review]  WITH CHECK ADD  CONSTRAINT [CK_Review_Rating] CHECK  (([Rating]>=(1) AND [Rating]<=(5)))

GO

ALTER TABLE [dbo].[Review] CHECK CONSTRAINT [CK_Review_Rating]

GO

ALTER TABLE [dbo].[Review]  WITH CHECK ADD  CONSTRAINT [CK_Review_Types] CHECK  ((([ReviewerType]='Freelancer' OR [ReviewerType]='Client') AND ([RevieweeType]='Freelancer' OR [RevieweeType]='Client')))

GO

ALTER TABLE [dbo].[Review] CHECK CONSTRAINT [CK_Review_Types]

GO

ALTER TABLE [dbo].[ServiceCategory]  WITH CHECK ADD  CONSTRAINT [CK_Category_Type] CHECK  (([CategoryType]='AI Skill' OR [CategoryType]='Service'))

GO

ALTER TABLE [dbo].[ServiceCategory] CHECK CONSTRAINT [CK_Category_Type]

GO

/****** Object:  StoredProcedure [dbo].[GeneratePaymentReport]    Script Date: 12/5/2026 7:10:25 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE   PROCEDURE [dbo].[GeneratePaymentReport] @StartDate DATE, @EndDate DATE
AS
BEGIN
 SET NOCOUNT ON;
 SELECT p.PaymentID, p.ProjectID, pr.ProjectTitle,
p.ClientID,
CONCAT(c.FirstName, ' ', c.LastName) AS ClientName,
p.FreelancerID, f.FullName AS FreelancerName,
 p.Amount,p.PaymentMethod,p.PaymentStatus,p.PaymentDate,p.TransactionReference
 FROM dbo.Payment p JOIN dbo.Project pr ON pr.ProjectID=p.ProjectID JOIN dbo.Client c ON c.ClientID=p.ClientID
 JOIN dbo.Freelancer f ON f.FreelancerID=p.FreelancerID
 WHERE p.PaymentDate>=@StartDate AND p.PaymentDate<DATEADD(DAY,1,@EndDate) ORDER BY p.PaymentDate DESC;
END;

GO

/****** Object:  StoredProcedure [dbo].[GetProjectsByClient]    Script Date: 12/5/2026 7:10:25 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE   PROCEDURE [dbo].[GetProjectsByClient]
    @ClientID INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT ProjectID,
           ProjectTitle,
           Budget,
           Deadline,
           ProjectStatus
    FROM dbo.Project
    WHERE ClientID = @ClientID;
END;

GO

/****** Object:  Trigger [dbo].[trg_Payment_RecalculateProject]    Script Date: 12/5/2026 7:10:25 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE   TRIGGER [dbo].[trg_Payment_RecalculateProject]
ON [dbo].[Payment] AFTER INSERT, UPDATE, DELETE
AS
BEGIN
 SET NOCOUNT ON;
 ;WITH ChangedProjects AS (SELECT ProjectID FROM inserted UNION SELECT ProjectID FROM deleted),
 Totals AS (SELECT pay.ProjectID, COALESCE(SUM(CASE WHEN pay.PaymentStatus='Completed' THEN pay.Amount ELSE 0 END),0) AS Paid
   FROM dbo.Payment pay JOIN ChangedProjects cp ON cp.ProjectID=pay.ProjectID GROUP BY pay.ProjectID)
 UPDATE pr SET PaidAmount=COALESCE(t.Paid,0), PaymentStatus=CASE WHEN COALESCE(t.Paid,0)>=pr.Budget AND pr.Budget>0 THEN 'Paid' WHEN COALESCE(t.Paid,0)>0 THEN 'Partially Paid' ELSE 'Unpaid' END
 FROM dbo.Project pr JOIN ChangedProjects cp ON cp.ProjectID=pr.ProjectID LEFT JOIN Totals t ON t.ProjectID=pr.ProjectID;
END;

GO

ALTER TABLE [dbo].[Payment] ENABLE TRIGGER [trg_Payment_RecalculateProject]

GO

/****** Object:  Trigger [dbo].[trg_AfterProjectAssignment]    Script Date: 12/5/2026 7:10:53 PM ******/
SET ANSI_NULLS ON

GO

SET QUOTED_IDENTIFIER ON

GO

CREATE TRIGGER [dbo].[trg_AfterProjectAssignment]

ON [dbo].[Project_Assignment]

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

ALTER TABLE [dbo].[Project_Assignment] ENABLE TRIGGER [trg_AfterProjectAssignment]

GO

USE [master]

GO

ALTER DATABASE [AIFreelanceDB] SET  READ_WRITE 

GO
