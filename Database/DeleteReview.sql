USE [GamePulse]
GO

SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
-- ============================================
-- Author:      Ryan Michael
-- Create date: 11/25/2026
-- Update date:
-- Description: Delete a user review
-- EXEC DeleteReview @ReviewID = 1, @UserID = 1
-- =============================================
alter PROCEDURE [dbo].[DeleteReview]
    @ReviewID INT,
    @UserID INT
AS
BEGIN
    -- SET NOCOUNT ON added to prevent extra result sets from
    -- interfering with SELECT statements.
    SET NOCOUNT ON;

    BEGIN TRY
        DELETE
        FROM dbo.Review
        WHERE ReviewID = @ReviewID
            AND UserID = @UserID
    END TRY
    BEGIN CATCH
        SELECT ERROR_MESSAGE() AS ErrorMessage;
    END CATCH
END
GO