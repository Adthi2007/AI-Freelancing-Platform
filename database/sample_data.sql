-- Catalog data only: no account, contact, credential or transaction records.
-- For further tests, create fictional accounts and records through the application.
USE [AIFreelanceDB];
GO

INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2001, N'AI Chatbot Development', N'Develops intelligent chatbots that answer customer questions, 
 provide support and communicate with users automatically.', N'Chatbot AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2002, N'AI Image Generation', N'Creates unique images, illustrations and digital artwork based 
 on text descriptions provided by users.', N'Generative AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2003, N'AI Data Analytics', N'Analyses large amounts of data, identifies patterns and generates useful 
 insights to support business decisions.', N'Data Science')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2004, N'AI Speech Recognition', N'Converts spoken language into written text and helps businesses process 
 voice commands and audio recordings.', N'Speech AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2005, N'AI Content Generation', N'Generates high-quality written content such as blog posts, product descriptions,
 emails and social media captions.', N'Generative AI')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2006, N'AI Fraud Detection', N'Detects unusual transaction patterns and identifies 
 potentially fraudulent activities.', N'Predictive Analytics')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2007, N'AI Recommendation System', N'Suggests products, services or content 
 based on users interests and preferences.', N'Machine Learning')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2008, N'AI Facial Recognition', N'Identifies and verifies human faces in images and videos
 for security and authentication applications.', N'Computer Vision')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2009, N'AI Language Translation', N'Translates text between different languages while maintaining the original meaning.', N'Natural Language Processing')
INSERT [dbo].[AI_Service] ([ServiceID], [ServiceName], [Description], [Category]) VALUES (2010, N'AI Video Generation', N'Creates videos from text prompts, images or scripts for marketing and educational purposes.', N'Generative AI')
GO

SET IDENTITY_INSERT [dbo].[AI_Skill] ON 

INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (1, N'Python', N'Python programming')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (2, N'Machine Learning', N'Developing ML models')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (3, N'Data Analysis', N'Analyzing data')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (4, N'Deep Learning', N'Developing neural networks')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (5, N'Computer Vision', N'Image and video processing')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (6, N'NLP', N'Natural language processing')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (7, N'Chatbot Development', N'Developing AI chatbots')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (8, N'Data Science', N'Extracting insights from data')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (9, N'Generative AI', N'Generating AI content')
INSERT [dbo].[AI_Skill] ([SkillID], [SkillName], [Description]) VALUES (10, N'AI Research', N'Researching AI technologies')
SET IDENTITY_INSERT [dbo].[AI_Skill] OFF
GO

SET IDENTITY_INSERT [dbo].[ServiceCategory] ON 

INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (1, N'Machine Learning', N'AI Skill', N'Machine learning and model development', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (2, N'Data Analysis', N'AI Skill', N'Data analytics and visualization', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (3, N'Web Development', N'Service', N'Website and application development', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
INSERT [dbo].[ServiceCategory] ([CategoryID], [CategoryName], [CategoryType], [Description], [IsActive], [CreatedAt]) VALUES (4, N'AI Chatbot', N'Service', N'Conversational AI solutions', 1, CAST(N'2026-12-01T18:04:35.2145233' AS DateTime2))
SET IDENTITY_INSERT [dbo].[ServiceCategory] OFF
GO
