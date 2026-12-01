USE [master];
GO
CREATE LOGIN [GamePulseUser] WITH PASSWORD = 'StrongPassword123!';
GO


USE [GamePulse];
GO
CREATE USER [GamePulseUser] FOR LOGIN [GamePulseUser];
GRANT EXECUTE TO [GamePulseUser];
GO