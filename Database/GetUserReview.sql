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
-- Description: Get user reviews for a game
-- EXEC GetUserReviews @GameID = 1, @UserID = 1
-- =============================================
CREATE PROCEDURE [dbo].[GetUserReviews]
    @GameID INT,
    @UserID INT

AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        SELECT
            ReviewID,
            GameID,
            Review,
            ReviewDate,
            UserID
        FROM dbo.Review
        WHERE GameID = @GameID
            AND UserID = @UserID
        ORDER BY ReviewDate DESC, ReviewID DESC

    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END
GO