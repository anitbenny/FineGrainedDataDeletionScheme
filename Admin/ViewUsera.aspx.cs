using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;


public partial class Admin_ViewUsera : System.Web.UI.Page
{
    dbconect db = new dbconect();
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
        ds.Clear();
        ds = db.discont("select * from UserRegister u,Login l where u.email=l.username and l.type='User'");

        DataList1.DataSource = ds;
        DataList1.DataBind();


    }
    protected void DataList1_DeleteCommand(object source, DataListCommandEventArgs e)
    {
        string username = ((Label)e.Item.FindControl("label2")).Text;
        bool b = db.extnon("update Login set st='0' where username='" + username + "'");
        show();
    }
    protected void DataList1_ItemDataBound(object sender, DataListItemEventArgs e)
    {
        string sts = ((Label)e.Item.FindControl("label7")).Text;
        if (sts == "0")
        {
            ((LinkButton)e.Item.FindControl("linkbutton2")).Visible = true;
            ((LinkButton)e.Item.FindControl("linkbutton3")).Visible = false;
        }
        else
        {
            ((LinkButton)e.Item.FindControl("linkbutton3")).Visible = true;
            ((LinkButton)e.Item.FindControl("linkbutton2")).Visible = false;
        }
    }
    protected void DataList1_UpdateCommand(object source, DataListCommandEventArgs e)
    {
         string username= ((Label)e.Item.FindControl("label2")).Text;
        bool b = db.extnon("update Login set st='1' where username='"+username+"'");
        show();
    }
}