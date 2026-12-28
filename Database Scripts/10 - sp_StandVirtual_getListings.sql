USE [RPA_dev]
GO
/****** Object:  StoredProcedure [dbo].[sp_StandVirtual_getListings]    Script Date: 18/03/2024 15:54:03 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		WideLH
-- Creation date: 18/04/2023
-- Description:	Store Procedure to get listings by request ID
-- =============================================

CREATE OR ALTER  PROCEDURE  [dbo].[sp_StandVirtual_getListings]
-- Add the parameters for the stored procedure here
		 @ID_REQUEST			[uniqueidentifier]

AS

BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

BEGIN TRY

	SELECT
		 [MARCA]
		,[MODELO]
		,[DESCRICAO]
		,[KM]
		,[COMBUSTIVEL]
		,[ANO]
		,[PRECO]
	FROM [dbo].[WLH_STANDVIRTUAL_LISTINGS]
	WHERE [ID_REQUEST] = @ID_REQUEST
	ORDER BY [CREATION_DATE] ASC

END TRY 

BEGIN CATCH  
    SELECT   
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_MESSAGE() AS ErrorMessage;  
END CATCH  
END