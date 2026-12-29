using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_DeletionHistory : System.Web.UI.Page
{
    dbconect db = new dbconect();
    DataSet ds = new DataSet();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            ds = db.discont("select s.filename as fname ,u.udate as udte,count(s.splitEncPath) as splits from split s inner join upload u on s.fileid=u.fileid  group by s.filename  , u.udate");
            if (ds.Tables[0].Rows.Count > 0)
            {
                DataList2.DataSource = ds;
                DataList2.DataBind();
            }
        }
    }
}