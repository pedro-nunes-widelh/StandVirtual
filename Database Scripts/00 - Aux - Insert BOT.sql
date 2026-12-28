Begin Tran

INSERT INTO [dbo].[WLH_BOTS]
           (--[ID],
                [BOT_TITLE]
           ,[BOT_DESC]
           ,[DT_CREATION]
           ,[DT_UPDATE]
           ,[LAST_USER]
           ,[STATUS])
     VALUES
           (--NEWID(),
            'ARIA - Bank Upload'
           ,'ARIA - Bank Upload'
           ,getdate()
           ,getdate()
           ,'Wide'
           ,'Ready')
		   

--ROLLBACK
COMMIT
