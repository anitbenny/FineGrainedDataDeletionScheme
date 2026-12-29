using System;
using System.Collections.Generic;
using System.Data;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Auditor_Aborted_Deletions : System.Web.UI.Page
{
    dbconect db = new dbconect();
    cryptography cry = new cryptography();
    DataSet ds = new DataSet();
    ECDSA_Algorithm ec = new ECDSA_Algorithm();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            showdata();
        }
        
    }
    public void showdata()
    {
        ds = db.discont("select * from verification where st=0 and op_type='M'");
        if (ds.Tables[0].Rows.Count > 0)
        {
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
    }
    public  bool BitArrayVerification;
    public bool hashsumverification;
    public bool hashsumcalc;
    public bool storageverification;
    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    { 

      
        string msghash = ((Label)GridView1.Rows[e.RowIndex].Cells[2].FindControl("Label1")).Text;
        string vid = ((Label)GridView1.Rows[e.RowIndex].Cells[2].FindControl("Label2")).Text;
        string pkey = db.extscalr("select pkey from cloud_Credential");
      
        string fname = GridView1.Rows[e.RowIndex].Cells[1].Text;
        string blkname = GridView1.Rows[e.RowIndex].Cells[2].Text;
        Session["fname"] = fname;
        string idsum = db.extscalr("select idSum from upload where filename='"+fname+"'");
        Session["bblk"] = blkname;
        string oldsig = db.extscalr("select signature from upload where filename='" + fname + "'");
        //storage checking
        bool b = ec.VerifySignature(pkey, idsum, oldsig);
        if (b == true)
        {
            storageverification = true;
            string path = Server.MapPath("~/encrypt/" + blkname);


            string cnt = System.IO.File.ReadAllText(path);
            int f = 0;
            string fileindex = "";
            //get bit array
            string bitArray = db.extscalr("select bitArray from BitArray");

            string[] ar = bitArray.Split(',');
            //creation of hashes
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
                 
            }
            else
            {
                H3--;
                ar[hash3] = H3.ToString();
            }

            if (f == 0)
            {
                BitArrayVerification= true;
            }
            else
            {
                BitArrayVerification = false;
            }


            ///ending of bitarray checking
            ///
            /// 
            ///calculating hashsum and checking
            ///

            string splitpath = "~/encrypt/" + blkname;

            DataSet ds = new DataSet();
            ds.Clear();
            ds = db.discont("select * from Split where splitEncPath='"+splitpath+"'");
            if (ds.Tables[0].Rows.Count>0)
            {
                string ha1 = ds.Tables[0].Rows[0]["hash"].ToString();
                string ha2 = ds.Tables[0].Rows[0]["hash2"].ToString();
                string ha3 = ds.Tables[0].Rows[0]["hash3"].ToString();
                string hashSum= ds.Tables[0].Rows[0]["hashSum"].ToString();

                string filecontent = File.ReadAllText(path);
                string c_ha1  = cry.sfoldHash1(filecontent, 99).ToString();
                string c_ha2 = cry.sfoldHash2(filecontent, 99).ToString();
                string c_ha3 = cry.sfoldHash3(filecontent, 99).ToString();
                if ((c_ha1==ha1)&&(c_ha2==ha2)&&(c_ha3==ha3))
                {
                    hashsumverification = true;
                }
                else
                {
                    hashsumverification = false;
                }
                int calc_hashsum =int.Parse( c_ha3) +int.Parse( c_ha2) +int.Parse( c_ha1);
                if (calc_hashsum.ToString()==hashSum)
                {
                    hashsumcalc = true;
                }
                else
                {
                    hashsumcalc = false;
                }

            }


        }
        else
        {
            storageverification = false;
        }


        Panel1.Visible = false;
        Panel2.Visible = true;
        Label3.Text = Session["bblk"].ToString();
        Label4.Text = Session["fname"].ToString();
  
        Session["store"] = storageverification.ToString();
        Session["bit"]= BitArrayVerification.ToString();
        Session["hash"] = hashsumverification.ToString();
        Session["sum"] = hashsumcalc.ToString();


        if (storageverification==BitArrayVerification==hashsumverification==hashsumcalc==true)
        {
            db.extnon("update verification set st=1 where vid='" + vid + "'");
           // ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('verification Successfull')</script>");
        }
        else
        {
            db.extnon("update verification set st=2 where vid='" + vid + "'");
            //ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('verification Successfull')</script>");
        }
        // Start timer to show the results after a delay
        Timer1.Enabled = true;

    }
    // Timer Tick Event - Updates labels after delay
    protected void Timer1_Tick(object sender, EventArgs e)
    {
        Timer1.Enabled = false; // Stop Timer after first execution

        // Hide loading images and update labels
        imgLoad1.Visible = false;
        imgLoad2.Visible = false;
        imgLoad3.Visible = false;
        imgLoad4.Visible = false;

        if (Session["store"].ToString()=="True")
        {
            stlabl.Text = "Success";
            stlabl.ForeColor = System.Drawing.Color.Green;

        }
        else {
            stlabl.Text = "Failed";
            stlabl.ForeColor = System.Drawing.Color.Red;
        }

        if (Session["bit"].ToString() == "True")
        {
            bitlabl.Text = "Success";
            bitlabl.ForeColor = System.Drawing.Color.Green;

        }
        else
        {
            bitlabl.Text = "Failed";
            bitlabl.ForeColor = System.Drawing.Color.Red;
        }

        if (Session["hash"].ToString() == "True")
        {
            hashlabl.Text = "Success";
            hashlabl.ForeColor = System.Drawing.Color.Green;

        }
        else
        {
            hashlabl.Text = "Failed";
            hashlabl.ForeColor = System.Drawing.Color.Red;
        }

        if (Session["sum"].ToString() == "True")
        {
            hashsumlabl.Text = "Success";
            hashsumlabl.ForeColor = System.Drawing.Color.Green;

        }
        else
        {
            hashsumlabl.Text = "Failed";
            hashsumlabl.ForeColor = System.Drawing.Color.Red;
        }

       
    }
}