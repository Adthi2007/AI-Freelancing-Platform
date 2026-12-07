USE [AIFreelanceDB];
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
