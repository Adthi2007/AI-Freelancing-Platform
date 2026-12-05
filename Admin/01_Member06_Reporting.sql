USE AIFreelanceDB;
GO

CREATE OR ALTER VIEW dbo.vw_AdminProjectReport AS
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

CREATE OR ALTER FUNCTION dbo.GetProjectPaidAmount(@ProjectID INT)
RETURNS DECIMAL(12,2)
AS
BEGIN
 DECLARE @Total DECIMAL(12,2);
 SELECT @Total=COALESCE(SUM(Amount),0) FROM dbo.Payment WHERE ProjectID=@ProjectID AND PaymentStatus='Completed';
 RETURN COALESCE(@Total,0);
END;
GO

CREATE OR ALTER PROCEDURE dbo.GeneratePaymentReport @StartDate DATE, @EndDate DATE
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

IF NOT EXISTS(SELECT 1 FROM dbo.ServiceCategory)
INSERT dbo.ServiceCategory(CategoryName,CategoryType,Description) VALUES
 ('Machine Learning','AI Skill','Machine learning and model development'),('Data Analysis','AI Skill','Data analytics and visualization'),
 ('Web Development','Service','Website and application development'),('AI Chatbot','Service','Conversational AI solutions');
GO

SELECT COLUMN_NAME, DATA_TYPE
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Project'
AND TABLE_SCHEMA = 'dbo';

SELECT COLUMN_NAME
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_NAME = 'Client'
AND TABLE_SCHEMA = 'dbo';

SELECT * FROM dbo.vw_AdminProjectReport;

SELECT dbo.GetProjectPaidAmount(1) AS TotalPaid;

EXEC dbo.GeneratePaymentReport
    @StartDate = '2026-12-01',
    @EndDate = '2026-12-31';