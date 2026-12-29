using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;

public partial class Auditor_Verify : System.Web.UI.Page
{
    dbconect db = new dbconect();
    cryptography cry = new cryptography();
    DataSet ds = new DataSet();
    ECDSA_Algorithm ec = new ECDSA_Algorithm();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            show();
        }
    }
    public void show()
    {
        ds = db.discont("select * from verification where st=0 and op_type='n'");
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        string msghash = ((Label)GridView1.Rows[e.RowIndex].Cells[2].FindControl("Label1")).Text;
        string vid = ((Label)GridView1.Rows[e.RowIndex].Cells[2].FindControl("Label2")).Text;
        string pkey = db.extscalr("select pkey from cloud_Credential");
        string fname = GridView1.Rows[e.RowIndex].Cells[1].Text;
        string oldsig = db.extscalr("select signature from upload where filename='" + fname + "'");

        //storage checking
        bool b = ec.VerifySignature(pkey, msghash,oldsig);
        if (b == true)
        {
            ds.Clear();
            ds = db.discont("select * from verification where vid='"+vid+"' ");
            if (ds.Tables[0].Rows.Count>0)
            {
                //deletion verification

                int hash1 = int.Parse(ds.Tables[0].Rows[0]["hash1"].ToString());
                int hash2 = int.Parse(ds.Tables[0].Rows[0]["hash2"].ToString());
                int hash3 = int.Parse(ds.Tables[0].Rows[0]["hash3"].ToString());

                string oldbitarray = ds.Tables[0].Rows[0]["Verif_bit_array"].ToString();
                string newbitarray = ds.Tables[0].Rows[0]["new_bitarray"].ToString();
                //store to list

                oldbitarray=oldbitarray.Replace(",", "");
                List<char> oldArrayList = new List<char>(oldbitarray.ToCharArray());
               

                int index1 = int.Parse(oldArrayList[hash1].ToString());
                index1--;
                oldArrayList[hash1] = char.Parse(index1.ToString());

                int index2 = int.Parse(oldArrayList[hash2].ToString());
                index2--;
                oldArrayList[hash2] = char.Parse(index2.ToString());
                

                int index3 = int.Parse(oldArrayList[hash3].ToString());
                index3--;
                oldArrayList[hash3] = char.Parse(index3.ToString());



                string result = string.Join(",", oldArrayList);

                if (result==newbitarray)
                {

                    db.extnon("update verification set st=1 where vid='" + vid + "'");
                    ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('verification Successfull')</script>");
                }
                else
                 {
                    db.extnon("update verification set st=2 where vid='" + vid + "'");
                    ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('verification Failure !!Data Missing')</script>");
                }

            }


        }
        else
        {
            db.extnon("update verification set st=2 where vid='" + vid + "'");
            ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('verification Failure !!Data Missing')</script>");
        }
        
        show();
    }
    protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
    {
       
    }
}