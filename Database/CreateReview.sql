USE [GamePulse]
GO

SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		Ryan Michael
-- Create date: 11/19/2026
-- Update date: 
-- Description:	Create Review
-- EXEC CreateReview @GameID = 4, @Review = 'Great game lots of fun', @UserID = 1
-- =============================================
alter PROCEDURE [dbo].[CreateReview]
	@GameID INT,
	@Review NVARCHAR(MAX),
	@UserID INT

AS
BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

	BEGIN TRY
		INSERT INTO dbo.Review (
		GameID,
		Review,
		ReviewDate,
		UserID)
		VALUES (
		@GameID,
		@Review,
		GETDATE(),
		@UserID)

	END TRY
	BEGIN CATCH
		SELECT ERROR_MESSAGE() AS ErrorMessage;
	END CATCH
END
GO