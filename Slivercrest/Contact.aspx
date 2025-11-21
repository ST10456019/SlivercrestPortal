<%@ Page Title="Contact" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Contact.aspx.cs" Inherits="SilvercrestPortal.Contact" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .content-section {
            background-color: #000000;
            padding: 2rem;
            border-radius: 8px;
            border: 2px solid #D6A354;
            margin-bottom: 2rem;
        }
        
        .content-section h1 {
            color: #D6A354;
            margin-bottom: 1.5rem;
            font-size: 2rem;
            text-align: center;
        }
        
        .contact-info {
            text-align: center;
        }
        
        .contact-text {
            font-size: 1.2rem;
            color: #FFFFFF;
            margin-bottom: 2rem;
        }
        
        .contact-list {
            list-style: none;
            max-width: 500px;
            margin: 0 auto;
            padding: 0;
        }
        
        .contact-list li {
            color: #FFFFFF;
            font-size: 1.1rem;
            padding: 0.8rem 0;
            border-bottom: 1px solid #D6A354;
        }
        
        .contact-list li:last-child {
            border-bottom: none;
        }
    </style>

    <div class="container">
        <section class="content-section">
            <h1>Contact Us</h1>
            <div class="contact-info">
                <p class="contact-text">If there are any issues please contact us on:</p>
                <ul class="contact-list">
                    <li>SilvercrestUniversity84@gmail.com - Email</li>
                    <li>5554290822 - contact number</li>
                    <li>@Silvercrest_University - Instagram</li>
                </ul>
            </div>
        </section>
    </div>
</asp:Content>