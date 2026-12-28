USE [RPA_dev]
GO
/****** Object:  StoredProcedure [dbo].[sp_StandVirtual_insertListing]    Script Date: 18/03/2024 15:54:03 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		WideLH
-- Creation date: 18/04/2023
-- Description:	Store Procedure to insert new listing details
-- =============================================

CREATE OR ALTER  PROCEDURE  [dbo].[sp_StandVirtual_insertListing]
-- Add the parameters for the stored procedure here
		 @ID_REQUEST			[uniqueidentifier]
		,@MARCA					[varchar](100)
		,@MODELO				[varchar](100)
		,@DESCRICAO				[varchar](max)
		,@KM					[varchar](50)
		,@COMBUSTIVEL			[varchar](100)
		,@ANO					[varchar](10)
		,@PRECO					[varchar](50)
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

							INSERT INTO [WLH_STANDVIRTUAL_LISTINGS]
										(
											 ID_REQUEST
											,MARCA
											,MODELO
											,DESCRICAO
											,KM
											,COMBUSTIVEL
											,ANO
											,PRECO
											,STATUS				
											,STATUS_MOTIVE		
											,CREATION_DATE		
											,LAST_UPDATE		
											,LAST_USER	
											,REPORT_IND										

										)				
							VALUES
								(			
										 @ID_REQUEST
										,@MARCA
										,@MODELO
										,@DESCRICAO
										,@KM
										,@COMBUSTIVEL
										,@ANO
										,@PRECO
										,@STATUS				
										,@STATUS_MOTIVE		
										,GETDATE()		
										,GETDATE()	
										,@LAST_USER
										,'FALSE'
								)

						COMMIT
					END
		
						SELECT top 1 [ID] from [WLH_STANDVIRTUAL_LISTINGS]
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