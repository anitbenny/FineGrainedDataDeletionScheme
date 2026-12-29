using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_ViewFiles : System.Web.UI.Page
{
    dbconect db = new dbconect();
    DataSet ds = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ds = db.discont("select * from upload");
            if (ds.Tables[0].Rows.Count>0)
            {
                DropDownList1.DataSource = ds;
                DropDownList1.DataTextField = "filename";
                DropDownList1.DataValueField = "fileid";
                DropDownList1.DataBind();
                DropDownList1.Items.Insert(0, "Choose Files....");
            }
        }
    }
    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        Panel1.Visible = true;
        ds = db.discont("select * from UserRegister where email in (select username  from upload  where fileid='"+DropDownList1.SelectedValue+"')");
        if (ds.Tables[0].Rows.Count > 0)
        {
            Label1.Text = ds.Tables[0].Rows[0]["Name"].ToString();
            Label2.Text = ds.Tables[0].Rows[0]["email"].ToString();
            Label3.Text = ds.Tables[0].Rows[0]["contact"].ToString();
            Label4.Text = ds.Tables[0].Rows[0]["address"].ToString();
            int cnt = int.Parse(db.extscalr("select count(*) from split where fileId='"+DropDownList1.SelectedValue+"'"));
            Label5.Text = cnt.ToString()+" / 10";
        }
    }
}