USE [AIFreelanceDB];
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
