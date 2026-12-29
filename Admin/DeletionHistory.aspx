<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="DeletionHistory.aspx.cs" Inherits="Admin_DeletionHistory" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <div class="mdc-layout-grid__cell stretch-card mdc-layout-grid__cell--span-12">  
        <div class="mdc-card table-responsive">  
            <div class="table-heading px-2 px-1 border-bottom">  
                <h1 class="mdc-card__title mdc-card__title--large">Deletion History</h1>  
            </div>  

            <table class="table">  
                <thead>  
                    <tr>  
                        
                        <th style="text-align:center">FileName</th>  
                        <th style="text-align:center">upload date</th>  
                        <th style="text-align:center">split count</th>  
                    </tr>  
                </thead>  
                <tbody>  
                    <asp:DataList ID="DataList2" runat="server" CssClass="table">  
                        <ItemTemplate>  
                            <tr style="text-align:center; ">  
 
                                <td style="text-align:center; border-top-color:white"><span style="margin-right:-160px"></span><asp:Label ID="Label2" runat="server" Text='<%#Bind("fname") %>'></asp:Label></td>  
                                <td style="text-align:center; border-top-color:white"><span style="margin-right:-170px"></span><asp:Label ID="Label3" runat="server" Text='<%#Bind("udte") %>'></asp:Label></td>  
                               <td style="text-align:center;"><asp:Label ID="Label4" runat="server" Text='<%#Bind("splits") %>' ></asp:Label> </td>  
                            </tr>  
                        </ItemTemplate>  
                    </asp:DataList>  
                </tbody>  
            </table>  
        </div>  
    </div>

</asp:Content>

