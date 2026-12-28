USE [RPA_dev]
GO
/****** Object:  StoredProcedure [dbo].[sp_StandVirtual_insertRequest]    Script Date: 18/03/2024 15:54:03 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		WideLH
-- Creation date: 18/04/2023
-- Description:	Store Procedure to insert new requests
-- =============================================

CREATE OR ALTER  PROCEDURE  [dbo].[sp_StandVirtual_insertRequest]
-- Add the parameters for the stored procedure here
		 @ID_EXEC				[uniqueidentifier]
		,@MARCA					[varchar](100)
		,@MODELO				[varchar](100)
		,@INPUT_FILE_PATH		[varchar](200)
		,@STATUS				[varchar](100)		
		,@STATUS_MOTIVE			[varchar](max)				
		,@LAST_USER				[varchar](120)	

AS

DECLARE	@IDCOUNT INT

BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT OFF;

	
	set @IDCOUNT = 0


BEGIN TRY


	IF @IDCOUNT = 0 
			BEGIN
			 --## Open Transaction ##
				BEGIN TRANSACTION 
					BEGIN
						-- Insert statements for procedure here

							INSERT INTO [WLH_REQUESTS_STANDVIRTUAL]
										(
											 ID_EXEC
											,MARCA
											,MODELO
											,FILE_PATH	
											,STATUS				
											,STATUS_MOTIVE		
											,CREATION_DATE		
											,LAST_UPDATE		
											,LAST_USER	
											,REPORT_IND										

										)				
							VALUES
								(			
										 @ID_EXEC
										,@MARCA
										,@MODELO
										,@INPUT_FILE_PATH	
										,@STATUS				
										,@STATUS_MOTIVE		
										,GETDATE()		
										,GETDATE()	
										,@LAST_USER
										,'FALSE'
								)

						COMMIT
					END
		
						SELECT top 1 [ID] from [WLH_REQUESTS_STANDVIRTUAL]
						order by LAST_UPDATE desc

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