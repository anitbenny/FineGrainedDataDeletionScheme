<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="index.aspx.cs" Inherits="Admin_index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
    <link href="../css/bootstrap.min.css" rel="stylesheet" />
    <div class="container">
        <div class="row">
            <div>
                <p align="justify">
                    <img src="images/trash1.jpg"  height="250px" width="250px" style="float:right;margin:10px 10px 10px 10px" class="img img-thumbnail"/>Despite tremendous advantages, cloud storage inevitably suffers from some new security problems because of the separation of 
                    outsourced data ownership and management, such as data conﬁdentiality, data integrity, data availability and data deletion .
                     These problems, speciﬁcally for data deletion, if not solved well, may impede the acceptance of cloud storage to the public .As the last 
                    phase of the data life cycle, data deletion directly determines whether the data life cycle can come to an end favourably, which is very
                     important for data security and privacy-preserving.</p>
                <p align="justify">
                    Firstly, most of the existing schemes cannot support ﬁne-grained data deletion.
                     Generally speaking, the data should be encrypted with a data key before uploading to the cloud server.
                    Therefore, the data deletion can be theoretically achieved by destroying the corresponding data decryption key to
                     make the related ciphertext unavailable. However, deleting the data decryption key will make the whole outsourced
                     ﬁle unavailable. In real applications, the user usually wants to delete part of the data. In this case, the user needs to update 
                    the whole outsourced ﬁle to achieve part deletion, resulting in particularly heavy computation overhead and communication 
                    burden both for the user and the cloud server. Therefore, it is desired to design ﬁne-grained outsourced data deletion schemes,
                     which should enable the user to delete some unnecessary data blocks ﬂexibly.
                 Secondly, most of the existing veriﬁable outsourced data deletion schemes cannot achieve the public veriﬁability of data deletion 
                    
                    results. We proposed a novel outsourced data deletion scheme called proof of erasability (PoE), which can provide the user with
                     the ability to efﬁciently verify the data deletion result. However, when the other veriﬁers (not the user) want to verify the data deletion
                     result, it will reveal the patterns that used to overwrite the physical mediums</p>
            </div>


        </div>
    </div>

</asp:Content>

