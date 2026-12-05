USE AIFreelanceDB;
GO
/* Member 05: Payment and Review tables. Run the shared support schema first. */
IF OBJECT_ID('dbo.Payment','U') IS NULL
CREATE TABLE dbo.Payment (
 PaymentID INT IDENTITY(1,1) PRIMARY KEY, ProjectID INT NOT NULL, ClientID INT NOT NULL, FreelancerID INT NOT NULL,
 Amount DECIMAL(12,2) NOT NULL, PaymentMethod NVARCHAR(50) NOT NULL, PaymentStatus VARCHAR(20) NOT NULL DEFAULT 'Pending',
 PaymentDate DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(), TransactionReference NVARCHAR(100) NULL,
 CONSTRAINT FK_Payment_Project FOREIGN KEY(ProjectID) REFERENCES dbo.Project(ProjectID),
 CONSTRAINT FK_Payment_Client FOREIGN KEY(ClientID) REFERENCES dbo.Client(ClientID),
 CONSTRAINT FK_Payment_Freelancer FOREIGN KEY(FreelancerID) REFERENCES dbo.Freelancer(FreelancerID),
 CONSTRAINT CK_Payment_Amount CHECK(Amount > 0),
 CONSTRAINT CK_Payment_Status CHECK(PaymentStatus IN ('Pending','Completed','Failed','Refunded')));
GO
IF OBJECT_ID('dbo.Review','U') IS NULL
CREATE TABLE dbo.Review (
 ReviewID INT IDENTITY(1,1) PRIMARY KEY, ProjectID INT NOT NULL, ReviewerType VARCHAR(10) NOT NULL, ReviewerID INT NOT NULL,
 RevieweeType VARCHAR(10) NOT NULL, RevieweeID INT NOT NULL, Rating INT NOT NULL, Comment NVARCHAR(1000), ReviewDate DATETIME2 NOT NULL DEFAULT SYSUTCDATETIME(),
 CONSTRAINT FK_Review_Project FOREIGN KEY(ProjectID) REFERENCES dbo.Project(ProjectID),
 CONSTRAINT CK_Review_Types CHECK(ReviewerType IN ('Client','Freelancer') AND RevieweeType IN ('Client','Freelancer')),
 CONSTRAINT CK_Review_Rating CHECK(Rating BETWEEN 1 AND 5),
 CONSTRAINT CK_Review_NoSelf CHECK(ReviewerType <> RevieweeType OR ReviewerID <> RevieweeID),
 CONSTRAINT UQ_Review_ProjectReviewer UNIQUE(ProjectID,ReviewerType,ReviewerID));
GO
CREATE OR ALTER TRIGGER dbo.trg_Payment_RecalculateProject
ON dbo.Payment AFTER INSERT, UPDATE, DELETE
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
