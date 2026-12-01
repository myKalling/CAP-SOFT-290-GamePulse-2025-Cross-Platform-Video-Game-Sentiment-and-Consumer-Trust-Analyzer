USE [GamePulse]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:      Ryan Michael
-- Create date: 11/25/2026
-- Update date:
-- Description: Update user review
-- EXEC UpdateReview @ReviewID = 1, @Review = 'Updated review', @UserID = 1
-- =============================================
CREATE PROCEDURE [dbo].[UpdateReview]
    @ReviewID INT,
    @Review NVARCHAR(MAX),
    @UserID INT

AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        UPDATE dbo.Review
        SET Review = @Review
        WHERE ReviewID = @ReviewID
            AND UserID = @UserID
    END TRY
    BEGIN CATCH
        SELECT ERROR_MESSAGE() AS ErrorMessage;
    END CATCH
END
GO