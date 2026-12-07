USE [master];
GO
CREATE DATABASE [AIFreelanceDB];
GO
USE [AIFreelanceDB];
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
