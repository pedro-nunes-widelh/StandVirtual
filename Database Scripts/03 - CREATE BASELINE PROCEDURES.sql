GO

/****** Object:  StoredProcedure [dbo].[sp_GetAlertMessagesAnomalias]    Script Date: 23-Oct-19 11:38:31 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE OR ALTER PROCEDURE  [dbo].[sp_GetAlertMessagesBankUpload]
--ALTER PROCEDURE  [dbo].[sp_GetAlertMessagesTrocos]

-- Add the parameters for the stored procedure here
	@PROCESS_ALERT_TABLE varchar(200)


AS


DECLARE @SQLString varchar(400)

SET @PROCESS_ALERT_TABLE = 'WLH_BOTS_ALERT_MESSAGES'
SET @SQLString =  'SELECT * FROM [DBO].'+ @PROCESS_ALERT_TABLE



BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

 

 BEGIN TRY

    --## Abre transação ##
   
	-- Insert statements for procedure here

		--SELECT * FROM [DBO].[WLH_BOTS_ALERT_MESSAGES]
		EXEC(@SQLString)

	
END TRY
BEGIN CATCH  


    SELECT   
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_MESSAGE() AS ErrorMessage;  
END CATCH;

END
GO


GO

/****** Object:  StoredProcedure [dbo].[sp_InsertBotLog]    Script Date: 23-Oct-19 11:39:02 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
--ALTER PROCEDURE  [dbo].[sp_InsertBotLog]
CREATE PROCEDURE  [dbo].[sp_InsertBotLog]

-- Add the parameters for the stored procedure here
	@botID varchar(60),
	@status varchar(60),
	@machineName varchar(120)--,
	--@execID varchar(60) OUTPUT

	
AS



BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

 
BEGIN TRY


    --## Abre transação ##
	BEGIN TRANSACTION 

   UPDATE [WLH_EXEC_LOGS]
		SET STATUS = 'Finished',
		DT_END = GETDATE()
		WHERE STATUS = 'Running'
		AND ID_BOT = @botID

	-- Insert statements for procedure here
	INSERT Into [dbo].[WLH_EXEC_LOGS] 
           ( [ID_BOT]  ,[DT_START] ,[STATUS],[MACHINE])  
		   VALUES ( @botID ,getdate() ,@status,@machineName)

     COMMIT

	 --@execID = ID_EXE
	 SELECT ID_EXEC FROM WLH_EXEC_LOGS 
			WHERE ID_BOT = @botID
			And STATUS = @status
			and MACHINE = @machineName

END TRY 
 
BEGIN CATCH  
--## Acaba transação "eliminando" insert e update ##
rollback TRANSACTION

    SELECT   
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_MESSAGE() AS ErrorMessage;  
END CATCH;    
END
GO


/****** Object:  StoredProcedure [dbo].[sp_InsertLogDetails]    Script Date: 23-Oct-19 14:38:57 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


-- =============================================
-- Author:		Keeping First
-- Create date: 2018-06-15
-- Description:	Store Procedure to insert new Log Details
-- =============================================
CREATE PROCEDURE  [dbo].[sp_InsertLogDetails]
--ALTER PROCEDURE  [dbo].[sp_InsertLogDetails]
-- Add the parameters for the stored procedure here
	 @ID_EXEC uniqueidentifier
	,@ID_MESSAGE smallint
	,@MESSAGE_DETAIL VARCHAR(200)

		
AS

DECLARE @STEP_TITLE VARCHAR(100)
DECLARE @STEP_DESC VARCHAR(MAX)
DECLARE @LOG_TYPE VARCHAR(50)
DECLARE	@DIFEXIST INT
DECLARE	@IDNUMBER INT

BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT OFF;


	set @IDNUMBER = 0
 
BEGIN TRY

 --Check if the key PONUMBER and ITEM exists
	SELECT @IDNUMBER = ID,
		   @STEP_TITLE = TITLE,
	       @STEP_DESC = [DESC],
		   @LOG_TYPE = [TYPE]
		FROM [WLH_BOTS_ALERT_MESSAGES]
		where ID = @ID_MESSAGE
   
   print @IDNUMBER
			IF @IDNUMBER = 0 

		 SELECT @IDNUMBER = ID,
				@STEP_TITLE = TITLE,
				@STEP_DESC = [DESC],
				@LOG_TYPE = [TYPE]
				FROM [WLH_BOTS_ALERT_MESSAGES]
				where ID = '6'

    --## Open Transaction ##
	BEGIN TRANSACTION 
   
   print @IDNUMBER
			IF @IDNUMBER > 0 

			BEGIN
				-- Insert statements for procedure here
					INSERT INTO [WLH_EXEC_LOGS_DETAILS]
								([ID_EXEC]
								,[DT_EXEC]
								,[STEP_TITLE]
								,[STEP_DESC]
								,[LOG_TYPE])
							VALUES
								(@ID_EXEC
								,GETDATE()
								,@STEP_TITLE
								,@STEP_DESC + ' - ' + @MESSAGE_DETAIL
								,@LOG_TYPE)
						
				COMMIT
			END
			ELSE ROLLBACK TRANSACTION;
			
END TRY 
 
BEGIN CATCH  
--## END TRANSACTION IF ERRORS ##
ROLLBACK TRANSACTION

    SELECT   
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_MESSAGE() AS ErrorMessage;  
END CATCH  
END
GO



GO

/****** Object:  StoredProcedure [dbo].[sp_UpdateBotLog]    Script Date: 23-Oct-19 11:40:13 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

-- =============================================
-- Author:		<Author,,Name>
-- Create date: <Create Date,,>
-- Description:	<Description,,>
-- =============================================
CREATE PROCEDURE  [dbo].[sp_UpdateBotLog]
--ALTER PROCEDURE  [dbo].[sp_UpdateBotLog]
-- Add the parameters for the stored procedure here
	@logBotID varchar(60),
	@status varchar(60)


	
AS


BEGIN
	-- SET NOCOUNT ON added to prevent extra result sets from
	-- interfering with SELECT statements.
	SET NOCOUNT ON;

 
BEGIN TRY


    --## Abre transação ##
	BEGIN TRANSACTION 

   
	-- Update statements for procedure here
     UPDATE [dbo].[WLH_EXEC_LOGS]  SET  [DT_END] = GETDATE()   ,[STATUS] = @status
			WHERE ID_EXEC = @logBotID

	COMMIT
END TRY 
 
BEGIN CATCH  
--## Acaba transação "eliminando" insert e update ##
rollback TRANSACTION

    SELECT   
        ERROR_NUMBER() AS ErrorNumber  
        ,ERROR_MESSAGE() AS ErrorMessage;  
END CATCH;    
END
GO

