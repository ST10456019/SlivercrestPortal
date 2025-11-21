<%@ Page Title="About" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="SilvercrestPortal.About" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .content-section {
            background-color: #000000;
            padding: 3rem;
            border-radius: 8px;
            border: 2px solid #D6A354;
            margin-bottom: 2rem;
            text-align: center;
        }
        
        .content-section h1 {
            color: #D6A354;
            margin-bottom: 2rem;
            font-size: 2.5rem;
        }
        
        .about-text {
            font-size: 1.3rem;
            color: #FFFFFF;
            margin-bottom: 2rem;
            line-height: 1.8;
        }
        
        .motto {
            font-size: 1.8rem;
            color: #E3C176;
            font-style: italic;
            font-weight: 600;
            margin-top: 2rem;
        }
    </style>

    <div class="content-section">
        <h1>About Silvercrest University</h1>
        <div class="about-text">
            Silvercrest University was founded by Mandy Moon in 1984 as a private university for all walks of life.
        </div>
        <div class="motto">
            "We will succeed"
        </div>
    </div>
</asp:Content>