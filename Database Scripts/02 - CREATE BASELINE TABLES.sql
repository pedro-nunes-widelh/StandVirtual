GO

/****** Object:  Table [dbo].[BOTS]    Script Date: 23-Oct-19 11:33:12 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[WLH_BOTS](
	[ID] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[BOT_TITLE] [nvarchar](100) NOT NULL,
	[BOT_DESC] [nvarchar](200) NOT NULL,
	[DT_CREATION] [datetime] NOT NULL,
	[DT_UPDATE] [datetime] NOT NULL,
	[LAST_USER] [nvarchar](100) NOT NULL,
	[STATUS] [nvarchar](50) NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[WLH_BOTS] ADD  CONSTRAINT [DF_BOTS_ID]  DEFAULT (newid()) FOR [ID]
GO

GO

/****** Object:  Table [dbo].[BOTS_ALERT_MESSAGES]    Script Date: 23-Oct-19 11:33:25 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[WLH_BOTS_ALERT_MESSAGES](
	[ID] [smallint] IDENTITY(1,1) NOT NULL,
	[TYPE] [varchar](50) NOT NULL,
	[TITLE] [varchar](100) NOT NULL,
	[DESC] [varchar](max) NOT NULL,
	[ACTION_DESC] [varchar](max) NOT NULL,
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO



/****** Object:  Table [dbo].[EXEC_LOGS]    Script Date: 23-Oct-19 11:33:52 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[WLH_EXEC_LOGS](
	[ID_EXEC] [uniqueidentifier] ROWGUIDCOL  NOT NULL,
	[ID_BOT] [uniqueidentifier] NOT NULL,
	[DT_START] [datetime] NOT NULL,
	[DT_END] [datetime] NULL,
	[STATUS] [nvarchar](50) NOT NULL,
	[MACHINE] [nvarchar](80) NOT NULL
) ON [PRIMARY]
GO

ALTER TABLE [dbo].[WLH_EXEC_LOGS] ADD  CONSTRAINT [DF_EXEC_LOGS_ID_EXEC]  DEFAULT (newid()) FOR [ID_EXEC]
GO

ALTER TABLE [dbo].[WLH_EXEC_LOGS] ADD  CONSTRAINT [DF_EXEC_LOGS_ID_BOT]  DEFAULT (newid()) FOR [ID_BOT]
GO

GO

/****** Object:  Table [dbo].[EXEC_LOGS_DETAILS]    Script Date: 23-Oct-19 11:34:04 ******/
SET ANSI_NULLS ON
GO

SET QUOTED_IDENTIFIER ON
GO

CREATE TABLE [dbo].[WLH_EXEC_LOGS_DETAILS](
	[ID_EXEC] [uniqueidentifier] NOT NULL,
	[DT_EXEC] [datetime] NOT NULL,
	[STEP_TITLE] [nvarchar](100) NOT NULL,
	[STEP_DESC] [nvarchar](max) NULL,
	[LOG_TYPE] [nvarchar](50) NOT NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO

