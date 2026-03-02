<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Blog.Home" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
      <style>
        /* Modern 2026 Mesh Gradient Background */
        body { 
            background-color: #f0f2f5;
            background-image: 
                radial-gradient(at 0% 0%, rgba(0, 123, 255, 0.05) 0px, transparent 50%),
                radial-gradient(at 100% 0%, rgba(255, 102, 153, 0.05) 0px, transparent 50%),
                radial-gradient(at 100% 100%, rgba(0, 123, 255, 0.05) 0px, transparent 50%),
                radial-gradient(at 0% 100%, rgba(255, 102, 153, 0.05) 0px, transparent 50%);
            background-attachment: fixed;
            min-height: 100vh;
            margin: 0;
        }

        .blog-container { 
            max-width: 900px; 
            margin: 40px auto; 
            padding: 0 20px;
        }

        .welcome-header {
            text-align: center;
            font-size: 3rem;
            font-weight: 800;
            color: #1e272e;
            margin: 40px 0;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.05);
        }

        /* Glassmorphism Effect for Cards */
        .blog-post {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px); /* Blurs the background behind card */
            border: 1px solid rgba(255, 255, 255, 0.3);
            border-radius: 24px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.04);
            padding: 40px;
            margin-bottom: 50px;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .blog-post:hover {
            transform: translateY(-10px);
            box-shadow: 0 20px 40px rgba(0,0,0,0.08);
            background: rgba(255, 255, 255, 1);
        }

        /* Fixed Title and Genre Layout */
        .post-header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 5px;
        }

        .post-title { 
            font-size: 34px; 
            font-weight: 800; 
            color: #1a1a1a; 
            margin: 0;
            letter-spacing: -0.5px;
        }

        .post-genre { 
            font-size: 11px; 
            font-weight: 800; 
            color: #fff; 
            background: linear-gradient(135deg, #007bff, #0056b3);
            padding: 6px 16px;
            border-radius: 50px;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 10px rgba(0, 123, 255, 0.3);
        }

        .post-author { 
            font-size: 14px; 
            color: #888; 
            margin-bottom: 25px; 
            display: block;
        }

        /* Image Styling */
        .post-img { 
            width: 100%; 
            height: 400px; 
            object-fit: cover; 
            border-radius: 16px; 
            margin-bottom: 30px;
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }

        .post-content { 
            font-size: 18px; 
            color: #34495e; 
            line-height: 1.8; 
            font-family: 'Georgia', serif; /* Classic serif for blog readability */
        }
    </style>

    <h1 class="welcome-header">The Daily Blog</h1>

    <div class="blog-container">
        <asp:Repeater ID="Repeater1" runat="server" DataSourceID="SqlDataSource1">
            <ItemTemplate>
                <div class="blog-post">
                    <div class="post-header-row">
                        <h2 class="post-title"><%# Eval("Title") %></h2>
                        <span class="post-genre"><%# Eval("Genre") %></span>
                    </div>
                    
                    <span class="post-author">Published by <strong><%# Eval("Author") %></strong></span>
                    
                    <asp:Image ID="imgBlog" runat="server" 
                         ImageUrl='<%# "~/" + Eval("Content_Image") %>'  
                         CssClass="post-img" 
                         AlternateText="Blog Image" />

                    <div class="post-content">
                        <%# Eval("Content") %>
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>
    </div>

    <p>
        <asp:SqlDataSource 
    ID="SqlDataSource1" 
    runat="server" 
    ConnectionString="<%$ ConnectionStrings:MyDbConn %>" 
    SelectCommand="SELECT [Title], [Author], [Content], [Content_Image], [Genre] FROM [Blog_Page] ORDER BY [Genre], [Title]">
</asp:SqlDataSource>
    </p>
</asp:Content>
