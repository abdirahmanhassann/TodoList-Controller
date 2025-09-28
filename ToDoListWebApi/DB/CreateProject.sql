USE [master]
GO
/****** Object:  Database [Project2]    Script Date: 28/09/2025 11:44:27 ******/
CREATE DATABASE [Project2]
 CONTAINMENT = NONE
 ON  PRIMARY 
( NAME = N'Project2', FILENAME = N'D:\SQL SERVER 2022\MSSQL16.SQLEXPRESS\MSSQL\DATA\Project2.mdf' , SIZE = 8192KB , MAXSIZE = UNLIMITED, FILEGROWTH = 65536KB )
 LOG ON 
( NAME = N'Project2_log', FILENAME = N'D:\SQL SERVER 2022\MSSQL16.SQLEXPRESS\MSSQL\DATA\Project2_log.ldf' , SIZE = 8192KB , MAXSIZE = 2048GB , FILEGROWTH = 65536KB )
 WITH CATALOG_COLLATION = DATABASE_DEFAULT, LEDGER = OFF
GO
ALTER DATABASE [Project2] SET COMPATIBILITY_LEVEL = 160
GO
IF (1 = FULLTEXTSERVICEPROPERTY('IsFullTextInstalled'))
begin
EXEC [Project2].[dbo].[sp_fulltext_database] @action = 'enable'
end
GO
ALTER DATABASE [Project2] SET ANSI_NULL_DEFAULT OFF 
GO
ALTER DATABASE [Project2] SET ANSI_NULLS OFF 
GO
ALTER DATABASE [Project2] SET ANSI_PADDING OFF 
GO
ALTER DATABASE [Project2] SET ANSI_WARNINGS OFF 
GO
ALTER DATABASE [Project2] SET ARITHABORT OFF 
GO
ALTER DATABASE [Project2] SET AUTO_CLOSE OFF 
GO
ALTER DATABASE [Project2] SET AUTO_SHRINK OFF 
GO
ALTER DATABASE [Project2] SET AUTO_UPDATE_STATISTICS ON 
GO
ALTER DATABASE [Project2] SET CURSOR_CLOSE_ON_COMMIT OFF 
GO
ALTER DATABASE [Project2] SET CURSOR_DEFAULT  GLOBAL 
GO
ALTER DATABASE [Project2] SET CONCAT_NULL_YIELDS_NULL OFF 
GO
ALTER DATABASE [Project2] SET NUMERIC_ROUNDABORT OFF 
GO
ALTER DATABASE [Project2] SET QUOTED_IDENTIFIER OFF 
GO
ALTER DATABASE [Project2] SET RECURSIVE_TRIGGERS OFF 
GO
ALTER DATABASE [Project2] SET  DISABLE_BROKER 
GO
ALTER DATABASE [Project2] SET AUTO_UPDATE_STATISTICS_ASYNC OFF 
GO
ALTER DATABASE [Project2] SET DATE_CORRELATION_OPTIMIZATION OFF 
GO
ALTER DATABASE [Project2] SET TRUSTWORTHY OFF 
GO
ALTER DATABASE [Project2] SET ALLOW_SNAPSHOT_ISOLATION OFF 
GO
ALTER DATABASE [Project2] SET PARAMETERIZATION SIMPLE 
GO
ALTER DATABASE [Project2] SET READ_COMMITTED_SNAPSHOT OFF 
GO
ALTER DATABASE [Project2] SET HONOR_BROKER_PRIORITY OFF 
GO
ALTER DATABASE [Project2] SET RECOVERY SIMPLE 
GO
ALTER DATABASE [Project2] SET  MULTI_USER 
GO
ALTER DATABASE [Project2] SET PAGE_VERIFY CHECKSUM  
GO
ALTER DATABASE [Project2] SET DB_CHAINING OFF 
GO
ALTER DATABASE [Project2] SET FILESTREAM( NON_TRANSACTED_ACCESS = OFF ) 
GO
ALTER DATABASE [Project2] SET TARGET_RECOVERY_TIME = 60 SECONDS 
GO
ALTER DATABASE [Project2] SET DELAYED_DURABILITY = DISABLED 
GO
ALTER DATABASE [Project2] SET ACCELERATED_DATABASE_RECOVERY = OFF  
GO
ALTER DATABASE [Project2] SET QUERY_STORE = ON
GO
ALTER DATABASE [Project2] SET QUERY_STORE (OPERATION_MODE = READ_WRITE, CLEANUP_POLICY = (STALE_QUERY_THRESHOLD_DAYS = 30), DATA_FLUSH_INTERVAL_SECONDS = 900, INTERVAL_LENGTH_MINUTES = 60, MAX_STORAGE_SIZE_MB = 1000, QUERY_CAPTURE_MODE = AUTO, SIZE_BASED_CLEANUP_MODE = AUTO, MAX_PLANS_PER_QUERY = 200, WAIT_STATS_CAPTURE_MODE = ON)
GO
USE [Project2]
GO
/****** Object:  Table [dbo].[tasks]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[tasks](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[title] [nvarchar](50) NOT NULL,
	[description] [nvarchar](50) NOT NULL,
	[isCompleted] [bit] NULL,
	[isDeleted] [bit] NULL,
	[userID] [int] NOT NULL
) ON [PRIMARY]
GO
/****** Object:  Table [dbo].[users]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE TABLE [dbo].[users](
	[id] [int] IDENTITY(1,1) NOT NULL,
	[loginID] [nvarchar](50) NOT NULL,
	[name] [nvarchar](50) NOT NULL,
	[password] [nvarchar](50) NOT NULL
) ON [PRIMARY]
GO
ALTER TABLE [dbo].[tasks] ADD  CONSTRAINT [DF_tasks_isCompleted]  DEFAULT ((0)) FOR [isCompleted]
GO
ALTER TABLE [dbo].[tasks] ADD  CONSTRAINT [DF_tasks_isDeleted]  DEFAULT ((0)) FOR [isDeleted]
GO
/****** Object:  StoredProcedure [dbo].[AddNewTask]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[AddNewTask] @title as nvarchar(50),@description as nvarchar(50),@loginID as nvarchar(50)
AS
	insert into tasks (title,description,userID) values (@title,@description,@loginID)

GO
/****** Object:  StoredProcedure [dbo].[CheckDuplicateUserName]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE PROCEDURE [dbo].[CheckDuplicateUserName] @loginID nvarchar(50)
AS
select loginID from users where loginID=@loginID
GO
/****** Object:  StoredProcedure [dbo].[CreateNewUser]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
create procedure [dbo].[CreateNewUser] @name nvarchar(50), @loginID nvarchar(50), @password nvarchar(50)
	AS
	insert into users (name, loginID, password) values (@name,@loginID,@password);
GO
/****** Object:  StoredProcedure [dbo].[DeleteTask]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
Create procedure [dbo].[DeleteTask] @taskId int
as 

update tasks set isDeleted=1 where id=@taskId
GO
/****** Object:  StoredProcedure [dbo].[GetAllTasks]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [dbo].[GetAllTasks] @loginID as nvarchar(50)
AS
select * from tasks where userID=@loginID and isDeleted=0

GO
/****** Object:  StoredProcedure [dbo].[Login]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [dbo].[Login] @loginID as nvarchar(50),@password as nvarchar (50)
AS
select * from users where loginID=@loginID and password=@password

GO
/****** Object:  StoredProcedure [dbo].[UpdateTask]    Script Date: 28/09/2025 11:44:27 ******/
SET ANSI_NULLS ON
GO
SET QUOTED_IDENTIFIER ON
GO
CREATE procedure [dbo].[UpdateTask] 
@id as int,
@title as nvarchar(50),
@description as nvarchar(50),
@isCompleted as bit,
@isDeleted as bit
AS
	UPDATE tasks
	set 
	title=@title, 
	description=@description, 
	isCompleted=@iscompleted, 
	isDeleted=@isDeleted
	where id=@id
	select * from tasks where id=@id
GO
USE [master]
GO
ALTER DATABASE [Project2] SET  READ_WRITE 
GO
