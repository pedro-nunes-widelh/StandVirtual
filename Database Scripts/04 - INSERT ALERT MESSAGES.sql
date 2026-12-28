
--commit
----rollback
--begin tran
--
--
/****** Object:  Table [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACT_INTG_CLIENTS]    Script Date: 17/09/2019 18:24:26 ******/
DROP TABLE [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
GO

/****** Object:  Table [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACT_INTG_CLIENTS]    Script Date: 17/09/2019 18:24:26 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO


CREATE TABLE [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS](
	[ID] [smallint] IDENTITY(1,1) NOT NULL,
	[TYPE] [varchar](50) NOT NULL,
	[TITLE] [varchar](100) NOT NULL,
	[DESC] [varchar](max) NOT NULL,
	[ACTION_DESC] [varchar](max) NOT NULL,
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
--######### 1 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Generic Alert',
'Anomalous execution with generic origin. Please contact Support Team',
'SoftBot:
- Record request with Status Not Conciliated and respective Motive
- Stop process execution
Support Team:
- Analyse the alert to identify the cause')

--######### 2 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Access Shared Folder',
'Impossibility to access shared folder',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to RPA Support Team
- Stop process execution
Support Team:
- Analyse the alert to identify the cause (e.g. folder path, folder name, permissions)')

--######### 3 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Login Navision',
'Impossibility to login Navision',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Stop process execution
Support Team:
- Analyse the alert to identify the cause (e.g. system unavailability, expired credentials)')

--######### 4 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Validate Reprocessing',
'Impossibility to validate reprocessing',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Stop process execution
Support Team:
- Analyse the alert to identify the cause (e.g. system unavailability)')

--######### 5 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Get and Prepare MT940/MT942 Data',
'Impossibility to prepare data from MT files',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Stop process execution
Support Team:
- Analyse the alert to identify the cause (e.g. folder path, folder name, permissions, file opened by another user)')

--######### 6 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Get Pending List',
'Impossibility to get Pending List',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Stop process execution
Support Team:
- Analyse the alert to identify the cause (e.g. system unavailability, permissions)')

--######### 7 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Get Clients List',
'Impossibility to get Clients List',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Stop process execution
Support Team:
- Analyse the alert to identify the cause (e.g. system unavailability, permissions)')

--######### 8 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Get Mapped Clients List',
'Impossibility to get Mapped Clients List',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Continue process execution
Support Team:
- Analyse the alert to identify the cause (e.g. folder path, folder name, permissions, file opened by another user)')

--######### 9 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Prepare Entity Name',
'Impossibility to prepare Entity name',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Stop process execution
Support Team:
- Analyse the alert to identify the cause (e.g. system unavailability)')

--######### 10 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Conciliate Movements',
'Impossibility to conciliate movements',
'SoftBot:
- Record request with Status Completed Alert and respective Motive
- Continue process execution
- If same day: Update request with Status Awaits Conciliation and reprocess request in next process execution
- If next day: Update request with Status Not Conciliated
Support Team:
- Analyse the alert to identify the cause (e.g. system unavailability)')

--######### 11 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Business',
'Conciliation Rules Application',
'Entity not found',
'SoftBot:
- Record request with Status Not Conciliated and respective Motive
- Continue process execution
Business Team:
- Analyse the alert to identify the cause
- Process request manually')

--######### 12 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Business',
'Conciliation Rules Application',
'Combinations not found for more than 5 pending records',
'SoftBot:
- Record request with Status Not Conciliated and respective Motive
- Continue process execution
Business Team:
- Analyse the alert to identify the cause
- Process request manually')

--######### 13 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Business',
'Conciliation Rules Application',
'No rules for conciliation were verified',
'SoftBot:
- Record request with Status Not Conciliated and respective Motive
- Continue process execution
Business Team:
- Analyse the alert to identify the cause
- Process request manually')

--######### 14 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Business',
'Conciliate Movements',
'Impossibility to conciliate movements - [Navision Error]',
'SoftBot:
- Record request with Status Not Conciliated and respective Motive
- Continue process execution
Business Team:
- Analyse the alert to identify the cause
- Process request manually')

--######### 15 ###### 
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Send Execution Report',
'Impossibility to send processing result',
'SoftBot:
- Record the alert and its detail in the Logs
Support Team:
- Analyse the alert to identify the cause (e.g. system unavailability)')

--######### 16 ######
INSERT INTO [dbo].[WLH_BOTS_ALERT_MESSAGES_EXTRACTS]
           ([TYPE]
           ,[TITLE]
           ,[DESC]
		   ,[ACTION_DESC])
     VALUES
           ('Technical',
'Get Check Clients List',
'Impossibility to get Check Clients List',
'SoftBot:
- Record the alert and its details in the Logs
- Send alert e-mail to the RPA Support Team
- Continue process execution
Support Team:
- Analyse the alert to identify the cause (e.g. folder path, folder name, permissions, file opened by another user)')