using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.IO;
using System.Net;


public partial class User_DownloadFiles : System.Web.UI.Page
{
    dbconect db = new dbconect();
    DataSet ds = new DataSet();
    cryptography cry = new cryptography();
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
        ds = db.discont("select * from upload where username='" + Session["user"] + "'");
        if (ds.Tables[0].Rows.Count > 0)
        {
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

    }
    protected void DataList1_UpdateCommand(object source, DataListCommandEventArgs e)
    {
        Dictionary<string, string> splitParts = new Dictionary<string, string>();
        string fid = ((Label)e.Item.FindControl("Label1")).Text;
        string fname = ((Label)e.Item.FindControl("Label2")).Text;

        string pkey_cloud = db.extscalr("select pkey from cloud_Credential ");


        int IdSum = int.Parse(db.extscalr("select idSum from upload where fileid='" + fid + "'"));

        string oldsig = db.extscalr("select signature from upload where fileid='" + fid+ "'");

        //Strorage verification Checking


        ECDSA_Algorithm ec = new ECDSA_Algorithm();
        bool b = ec.VerifySignature(pkey_cloud, IdSum.ToString(), oldsig);
        if (b==true)
        {

      

        string skey = db.extscalr("select skey from UserRegister where email='" + Session["user"] + "'");

        ds = db.discont("select [splitEncPath] from split where fileId='"+fid+"' order by split_id asc");
        if (ds.Tables[0].Rows.Count > 0)
        {
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                splitParts.Add(ds.Tables[0].Rows[i]["splitEncPath"].ToString(),skey);
            }
        }
        string orginalText = "";
        foreach (var item in splitParts)
        {
            string path = Server.MapPath(item.Key);
            string cipherText = File.ReadAllText(path);
            string decryptText = cry.Decrypt(cipherText, item.Value);
            orginalText = orginalText + decryptText;
        }
        string decryptPath = "~/Decrypt/"+fname;
        File.WriteAllText(Server.MapPath(decryptPath), orginalText);
        string outputpath =Server.MapPath( "~/Decrypt/" + fname);
        //DOwnload
        try
        {
            WebClient req = new WebClient();
            HttpResponse response = HttpContext.Current.Response;
            response.Clear();
            response.ClearContent();
            response.ClearHeaders();
            response.Buffer = true;
            response.AddHeader("Content-Disposition", "attachment;filename=" + Path.GetFileName(outputpath));
            Response.WriteFile(outputpath);

            Response.Flush();
            response.End();
        }
        catch (Exception ex)
        {
        }
        }
        else
        {
            ClientScript.RegisterStartupScript(GetType(), "", "<script>alert('signature verification failed')</script>");
        }

    }
}