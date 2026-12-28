USE [RPA_dev]
GO
/****** Object:  StoredProcedure [dbo].[sp_StandVirtual_updateReportInd]    Script Date: 07/02/2024 16:15:25 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		WideLH
-- Creation date: 18/04/2023
-- Description:	Store Procedure to update report indicator
-- =============================================

CREATE OR ALTER   PROCEDURE  [dbo].[sp_StandVirtual_updateReportInd]
-- Add the parameters for the stored procedure here		
 @ID_EXEC				[uniqueidentifier]

AS


DECLARE	@IDCOUNT INT

BEGIN
	

BEGIN TRY

	BEGIN
			 --## Open Transaction ##
	BEGIN TRANSACTION 
		BEGIN
			-- Insert statements for procedure here
	
					UPDATE [dbo].[WLH_REQUESTS_STANDVIRTUAL]
						SET REPORT_IND = 'TRUE'
							,LAST_UPDATE = GETDATE()
						WHERE 
						(ID_EXEC = @ID_EXEC
						OR REPORT_IND = 'FALSE')


					--********************* UPDATE REQUEST DETAILS
					UPDATE [dbo].[WLH_STANDVIRTUAL_LISTINGS]
						SET REPORT_IND = 'TRUE'
						,LAST_UPDATE = GETDATE()
						WHERE 1=1
						AND ID_REQUEST in (SELECT ID FROM [dbo].[WLH_REQUESTS_STANDVIRTUAL]
													WHERE 1=1
													AND ID_EXEC = @ID_EXEC)
						OR REPORT_IND = 'FALSE'
		
			COMMIT
		END
		
	END


END TRY 

BEGIN CATCH  
--## END TRANSACTION IF ERRORS ##
ROLLBACK TRANSACTION

    SELECT   
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_MESSAGE() AS ErrorMessage;  
END CATCH  
END