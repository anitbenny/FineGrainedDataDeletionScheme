using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Text;
using Nethereum.Signer;
using System.IO;

public partial class User_DeleteMyFiles : System.Web.UI.Page
{
    dbconect db = new dbconect();
    cryptography cry = new cryptography();
    DataSet ds = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            show();
        }
    }
    public void show()
    {
        DataSet ds = new DataSet();
        ds = db.discont("select * from upload where username='" + Session["user"].ToString() + "'");
        if (ds.Tables[0].Rows.Count > 0)
        {
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

    }
    protected void DataList1_UpdateCommand(object source, DataListCommandEventArgs e)
    {
        DataList1.Visible = false;
        Panel1.Visible = true;
        string fileid = ((Label)e.Item.FindControl("Label1")).Text;
        string fname = ((Label)e.Item.FindControl("Label2")).Text;
        Label3.Text = fname ;
        Session["fileid"] = fileid;

        ds = db.discont("select * from split where fileId='"+fileid+"'");
        if (ds.Tables[0].Rows.Count > 0)
        {
            DataList2.DataSource = ds;
            DataList2.DataBind();
        }
        int j = 1;
        for (int i = 0; i < DataList2.Items.Count; i++)
        {
            ((Label)DataList2.Items[i].FindControl("Label2")).Text =( "DataBlock "+j).ToString();
            j++;
        }

        
    }
    protected void Button2_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/User/DeleteMyFiles.aspx");
    }
    protected void Button1_Click(object sender, EventArgs e)
    {
        List<int> deletionId = new List<int>();
        List<string> deletionFilePath = new List<string>();


        for (int i = 0; i < DataList2.Items.Count; i++)
        {
            if (((CheckBox)DataList2.Items[i].FindControl("CheckBox1")).Checked==true)
            {
              int splitid=  int.Parse(((Label)DataList2.Items[i].FindControl("Label1")).Text);
              deletionId.Add(splitid);
            }
        }

        for (int i = 0; i < deletionId.Count; i++)
        {
            string path = db.extscalr("select [splitEncPath] from split where [split_id]='"+deletionId[i]+"'");
            deletionFilePath.Add(path);
        }
        //Updating IdSum

        int idsum = 0;
        for (int i = 0; i < deletionFilePath.Count; i++)
        {
            string cnt = System.IO.File.ReadAllText(Server.MapPath(deletionFilePath[i]));
            int idhash=cry.idSumHash(cnt, 99);
            idsum = idsum +idhash;
        }

        List<string> fullsplits = new List<string>();
        //Full splits
        for (int i = 0; i < DataList2.Items.Count; i++)
        {
           
                string splitid =  ((Label)DataList2.Items[i].FindControl("Label1")).Text;
                fullsplits.Add(splitid);
             
        }
        List<string> fullsplitsIDpath = new List<string>();
        //fullsplitpath
        for (int i = 0; i < fullsplits.Count; i++)
        {
            string path = db.extscalr("select [splitEncPath] from split where [split_id]='" + fullsplits[i] + "'");
            fullsplitsIDpath.Add(path);
        }
        int FullSplits_idsum = 0;
        for (int i = 0; i < fullsplitsIDpath.Count; i++)
        {
            string cnt = System.IO.File.ReadAllText(Server.MapPath(fullsplitsIDpath[i]));
            int idhash = cry.idSumHash(cnt, 99);
            FullSplits_idsum = FullSplits_idsum + idhash;
        }

       ECDSA_Algorithm ec = new ECDSA_Algorithm();

        string skey_cloud = db.extscalr("select skey from cloud_Credential ");
        string pkey_cloud = db.extscalr("select pkey from cloud_Credential ");


        int oldIdSum =int.Parse( db.extscalr("select idSum from upload where fileid='"+Session["fileid"]+"'"));
        int newIdHash = oldIdSum - idsum;
        string updatedsig = ec.GenerateSignature(skey_cloud, newIdHash.ToString());




        string oldsig =  db.extscalr("select signature from upload where fileid='" + Session["fileid"] + "'");
       
        //Strorage verification Checking



        bool b = ec.VerifySignature(pkey_cloud, oldIdSum.ToString(),oldsig);



        if (b==true)
        {
            //Updating hashSum
            db.extnon("update upload set idSum='" + newIdHash + "',signature='"+ updatedsig + "' where fileid='" + Session["fileid"] + "'");

            

            //updating bit array
            string bitArray = db.extscalr("select bitArray from BitArray");
          
            string[] ar = bitArray.Split(',');
            int f = 0;

            string fileindex = "";
            for (int i = 0; i < deletionFilePath.Count; i++)
            {


                string old_array_transfer = bitArray;

                string cnt = System.IO.File.ReadAllText(Server.MapPath(deletionFilePath[i]));
                string fileblock = Path.GetFileName(MapPath(deletionFilePath[i]));
                int hash1 = cry.sfoldHash1(cnt, 99);
                int hash2 = cry.sfoldHash2(cnt, 99);
                int hash3 = cry.sfoldHash3(cnt, 99);
                //managing bitArray
              //changing each bit based in the deletion hash
                string h1 = ar[hash1];
                int H1 = int.Parse(h1);
                if (h1 == "0")
                {
                    f = 1;
                    fileindex = i.ToString();
                    break;
                }
                else
                {
                    H1--;
                    ar[hash1] = H1.ToString();
                }
               

                string h2 = ar[hash2];
                int H2 = int.Parse(h2);
                if (h2 == "0")
                {
                    f = 1;
                    fileindex = i.ToString();
                    break;
                }
                else
                {
                    H2--;
                    ar[hash2] = H2.ToString();
                }
                string h3 = ar[hash3];
                int H3 = int.Parse(h3);

                if (h3 == "0")
                {
                    f = 1;
                    fileindex = i.ToString();
                    break;
                }
                else
                {
                    H3--;
                    ar[hash3] = H3.ToString();
                }

                var result1 = new StringBuilder();
                foreach (var item in ar)
                {

                    result1.Append(item);
                    result1.Append(",");
                }
                string bA = result1.ToString();
                int l = bA.Length;
                int index = bA.LastIndexOf(',');
                string bitar = bA.Remove((index));


                db.extnon("insert into verification values('" + Label3.Text + "','"+fileblock+"','" + newIdHash + "','" + Session["user"] + "','" + 0 + "', '" + old_array_transfer + "','"+hash1+"','"+hash2+"','"+hash3+"','"+ bitar + "','n')");

            }
            if (f==0)
            {

                //sending to TPA for deletion verification

                var result = new StringBuilder();
                foreach (var item in ar)
                {

                    result.Append(item);
                    result.Append(",");
                }
                string bA = result.ToString();
                int l = bA.Length;
                int index = bA.LastIndexOf(',');
                string bitar = bA.Remove((index));

                db.extnon("update BitArray set bitArray='" + bitar + "'");

                for (int i = 0; i < deletionFilePath.Count; i++)
                {
                    db.extnon("delete from split where [splitEncPath]='" + deletionFilePath[i] + "'");
                    System.IO.File.Delete(Server.MapPath(deletionFilePath[i]));
                }

                int count = 0;
                try
                {
                    count = int.Parse(db.extscalr("select count(fileid) from split where fileid='" + Session["fileid"].ToString() + "'"));
                }
                catch (Exception)
                {
                    count = 0;

                }

                if (count == 0)
                {
                    db.extnon("delete from upload where fileid='" + Session["fileid"].ToString() + "'");
                    Response.Redirect("~/User/DeleteMyFiles.aspx");
                }
                else
                {
                    string script = @"alert('deletion Success.Contact TPA for deletion verification!');
                                 window.location.href = 'DeleteMyFiles.aspx';";

                    // Register the script to execute on page load
                    ClientScript.RegisterStartupScript(this.GetType(), "PopupAndRedirect", script, true);
                }
            }
            else
            {
                string fileblock = Path.GetFileName(MapPath(deletionFilePath[int.Parse(fileindex)]));
                db.extnon("insert into verification values('" + Label3.Text + "','" + fileblock + "','" + 0 + "','" + Session["user"] + "','" + 0 + "', '" + 0 + "','" + 0 + "','" + 0 + "','" + 0 + "','" + 0 + "','M')");

                ClientScript.RegisterStartupScript(GetType(), "", "<script>alert('Deletion Operation Aborted!!! due to CBF Verification Fail.Wait For Auditor Response!!')</script>");
            }

        }
        else
        {

            ClientScript.RegisterStartupScript(GetType(), "", "<script>alert('Deletion Aborted!! Storage Verification Fails')</script>");


        }


        show();
    }
}