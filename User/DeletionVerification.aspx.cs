using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class User_DeletionVerification : System.Web.UI.Page
{
    dbconect db = new dbconect();
    DataSet ds = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ds = db.discont("select top 5 * from verification where username='"+Session["user"]+"' and op_type='"+'n'+"' ");
            if (ds.Tables[0].Rows.Count > 0)
            {
                DataList2.DataSource = ds;
                DataList2.DataBind();
                for (int i = 0; i < DataList2.Items.Count; i++)
                {
                    ((Label)DataList2.Items[i].FindControl("Label1")).Text = (i + 1) + "     ".ToString();
                    string st = ((Label)DataList2.Items[i].FindControl("Label4")).Text;
                    string type= ((Label)DataList2.Items[i].FindControl("Label5")).Text;
                    
                    if (st == "0")
                    {
                        ((Panel)DataList2.Items[i].FindControl("Panel3")).Visible = true;
                        ((Panel)DataList2.Items[i].FindControl("Panel2")).Visible = false;
                        ((Panel)DataList2.Items[i].FindControl("Panel1")).Visible = false;
                    }
                    else if (st == "1")
                    {

                        ((Panel)DataList2.Items[i].FindControl("Panel3")).Visible = false;
                        ((Panel)DataList2.Items[i].FindControl("Panel2")).Visible = true;
                        ((Panel)DataList2.Items[i].FindControl("Panel1")).Visible = false;
                    }
                    else
                    {
                        ((Panel)DataList2.Items[i].FindControl("Panel3")).Visible = false;
                        ((Panel)DataList2.Items[i].FindControl("Panel2")).Visible = false;
                        ((Panel)DataList2.Items[i].FindControl("Panel1")).Visible = true;
                    }
                }
            }

            ds.Clear();



            ds = db.discont("select top 5 * from verification where username='" + Session["user"] + "' and op_type='" + 'M' + "' ");
            if (ds.Tables[0].Rows.Count > 0)
            {
                DataList1.DataSource = ds;
                DataList1.DataBind();
                for (int i = 0; i < DataList1.Items.Count; i++)
                {
                    
                    string st = ((Label)DataList1.Items[i].FindControl("Label4")).Text;
                    string type = ((Label)DataList1.Items[i].FindControl("Label5")).Text;

                    if (st == "0")
                    {
                        ((Panel)DataList1.Items[i].FindControl("Panel3")).Visible = true;
                        ((Panel)DataList1.Items[i].FindControl("Panel2")).Visible = false;
                        ((Panel)DataList1.Items[i].FindControl("Panel1")).Visible = false;
                    }
                    else if (st == "1")
                    {

                        ((Panel)DataList1.Items[i].FindControl("Panel3")).Visible = false;
                        ((Panel)DataList1.Items[i].FindControl("Panel2")).Visible = true;
                        ((Panel)DataList1.Items[i].FindControl("Panel1")).Visible = false;
                    }
                    else
                    {
                        ((Panel)DataList1.Items[i].FindControl("Panel3")).Visible = false;
                        ((Panel)DataList1.Items[i].FindControl("Panel2")).Visible = false;
                        ((Panel)DataList1.Items[i].FindControl("Panel1")).Visible = true;
                    }
                }
            }
        }
    }
}