<%@ Page Title="" Language="C#" MasterPageFile="~/User/AdminMasterPage.master" AutoEventWireup="true" CodeFile="Index.aspx.cs" Inherits="User_Index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <link href="../Content/bootstrap.min.css" rel="stylesheet" />
    <form runat="server">
         <div class="row">
             <div class="col-lg-1" ></div>
            <div class="col-lg-10" style="border-radius:8px;text-align:center;background-color:lightcyan;box-shadow:4px 4px 8px inset;">
   
                <h4 style="color:darkblue;font-weight:bolder">MANAGE FILES</h4>


            </div>
                          <div class="col-lg-1 " ></div>
        </div>
        <br /> <br />
    <div class="row" style="width:100%">
           <div class="col-lg-1 " ></div>
        <div class="col-lg-10">
            <table class="table table-hover" > 
                <tr>
                    <td colspan="2" style="text-align:center">
                         <img src="images/security.jpg"  class="img img-thumbnail"  width="600px"/>
                    </td>
                </tr>
                <tr>
                    <td  style="text-align:center">FileName</td>
                     <td  style="text-align:center">
                         <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                         <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="**Required" ForeColor="Red" ControlToValidate="TextBox1"></asp:RequiredFieldValidator>
                     </td>
                </tr>
                <tr>
                    <td  style="text-align:center">Upload File</td>
                    <td  style="text-align:center"> <asp:FileUpload ID="FileUpload1" runat="server"  CssClass="form-control"/>

                        <br />
                       *** NOTE:It is recommended to upload Text Files
                    </td>
                </tr>
                <tr >
                    <td style="text-align:center" colspan="2" >     
                        <asp:Button ID="Button1" runat="server" Text="upload" OnClick="Button1_Click" CssClass="form-control btn btn-primary" />

                    </td>
                </tr>
        
   
                </table>
        </div>
          <div class="col-lg-1 " ></div>
    </div>

         
   
       
     </form>
</asp:Content>

