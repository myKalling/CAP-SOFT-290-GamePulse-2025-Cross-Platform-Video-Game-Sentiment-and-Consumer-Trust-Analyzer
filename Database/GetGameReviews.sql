USE [GamePulse]
GO

/****** Object:  StoredProcedure [dbo].[GetGameReviews]    Script Date: 12/1/2026 9:30:34 AM ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:      Ryan Michael
-- Create date: 11/01/2026
-- Update date: 11/20/2026
-- Description: Get 5 highest and 5 lowest rated reviews
-- EXEC GetGameReviews @GameID = 1
-- =============================================
CREATE PROCEDURE [dbo].[GetGameReviews]
    @GameID INT
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY
        WITH HighReviews AS (
            SELECT TOP (5)
                r.ReviewID,
                r.GameID,
                r.Review,
                r.Sentiment,
                'High' AS ReviewType
            FROM dbo.Review AS r
            WHERE r.GameID = @GameID
                AND r.Sentiment IS NOT NULL
            ORDER BY
                r.Sentiment DESC,
                r.ReviewID ASC
        ),
        LowReviews AS (
            SELECT TOP (5)
                r.ReviewID,
                r.GameID,
                r.Review,
                r.Sentiment,
                'Low' AS ReviewType
            FROM dbo.Review AS r
            WHERE r.GameID = @GameID
                AND r.Sentiment IS NOT NULL
            ORDER BY
                r.Sentiment ASC,
                r.ReviewID DESC
        )
        SELECT * FROM HighReviews
        UNION ALL
        SELECT * FROM LowReviews;

    END TRY
    BEGIN CATCH
        THROW;
    END CATCH
END;
GO


