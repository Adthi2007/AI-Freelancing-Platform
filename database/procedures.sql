USE [AIFreelanceDB];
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
