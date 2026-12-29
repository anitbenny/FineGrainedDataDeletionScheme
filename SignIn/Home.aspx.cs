using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class SignIn_Home : System.Web.UI.Page
{
    dbconect db = new dbconect();
    DataSet ds = new DataSet();
    ECDSA_Algorithm ecdsa = new ECDSA_Algorithm();
    protected void Page_Load(object sender, EventArgs e)
    {

        if (!IsPostBack)
        {
            int c = 0;
            try
            {
                c = int.Parse(db.extscalr("select count(*) from cloud_Credential"));
            }
            catch (Exception ex)
            {
                c = 0;
            }
            if (c == 0)
            {
                string[] ar = ecdsa.GenerateKeyPair();
                db.extnon("insert into cloud_Credential values('" + ar[0] + "','" + ar[1] + "')");

            }
        }
    }







    protected void Button1_Click(object sender, EventArgs e)
    {
        ds.Clear();
        ds = db.discont("select * from login where username='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'");
        if (ds.Tables[0].Rows.Count == 1)
        {
            string sts = ds.Tables[0].Rows[0]["st"].ToString();
            string type = ds.Tables[0].Rows[0]["type"].ToString();
            if (sts == "1")
            {

                if (type == "Admin")
                {

                    Response.Redirect("~/Admin/index.aspx");
                }
                else if (type == "User")
                {
                    Session["user"] = TextBox1.Text;

                    Response.Redirect("~/User/Home.aspx");
                }
                else if (type == "Auditor")
                {
                    Session["user"] = TextBox1.Text;

                    Response.Redirect("~/Auditor/Home.aspx");
                }


            }
            else
            {
                RegisterStartupScript("", "<script Language=JavaScript>alert('You have Been Blocked')</Script>");
            }


        }
        else
        {
            RegisterStartupScript("", "<script Language=JavaScript>alert('Invalid username or password')</Script>");
        }
    }








    protected void Button2_Click(object sender, EventArgs e)
    {
       
    }

    protected void LinkButton1_Click(object sender, EventArgs e)
    {
        string username = "";
        try
        {
            // Check if username already exists in the login table
            username = db.extscalr("Select username from Login where username='" + TextBox4.Text + "'");
        }
        catch (Exception ex)
        {
            // Log the exception if needed
            username = "";
        }

        if (string.IsNullOrEmpty(username)) // If username doesn't exist, proceed
        {
            // Generate keys using the ECDSA algorithm
            string[] key = ecdsa.GenerateKeyPair();

            // Insert new user into UserRegister and Login tables
            bool registerSuccess = db.extnon("insert into UserRegister values('" + TextBox3.Text + "','" + TextBox4.Text + "','" + TextBox5.Text + "','" + TextBox7.Text + "','" + key[1] + "','" + key[0] + "','" + DropDownList1.SelectedValue + "')");
            bool loginSuccess = db.extnon("insert into Login values('" + TextBox4.Text + "','" + TextBox6.Text + "','0','" + DropDownList1.SelectedValue + "')");

            // Check if both inserts are successful
            if (registerSuccess && loginSuccess)
            {
                // Clear the textboxes upon successful registration
                TextBox3.Text = TextBox4.Text = TextBox5.Text = TextBox6.Text = TextBox7.Text = "";

                // Show a success message
                ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('Registration Successful')</script>");
            }
            else
            {
                // Handle failure in insertion (optional logging or message to user)
                ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('Registration failed, please try again.')</script>");
            }
        }
        else
        {
            // Handle case where username already exists
            ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('Username already exists, please choose another.')</script>");
        }

    }
}