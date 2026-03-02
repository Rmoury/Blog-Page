CREATE TABLE [dbo].[Blog_Page](
	[blog_id] [int] IDENTITY(1,1) NOT NULL,
	[Title] [varchar](500) NULL,
	[Author] [varchar](150) NULL,
	[Content] [varchar](max) NULL,
	[Content_Image] [varchar](max) NULL,
	[Genre] [varchar](100) NULL
) ON [PRIMARY] TEXTIMAGE_ON [PRIMARY]
GO
