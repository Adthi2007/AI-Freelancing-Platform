USE [AIFreelanceDB];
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
