using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;
using System.Data;
using Nethereum.Signer;

public partial class User_Index : System.Web.UI.Page
{
    List<string> Packets = new List<string>();
    cryptography cry = new cryptography();
    dbconect db = new dbconect();
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
         
        }
    }
    
    protected void Button1_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile)
        {


            string filename = TextBox1.Text + FileUpload1.FileName;
            string path = "~/Content/" + TextBox1.Text + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(path));
            //Slpitting of files


            SplitFile(Server.MapPath(path), 10, filename);
            string skey = db.extscalr("select skey from UserRegister where email='" + Session["user"] + "'");

            // List<string> ekeyList = new List<string>();
            for (int i = 0; i < 10; i++)
            {
                string encpath = Server.MapPath("~/encrypt/" + Packets[i]);
                string splitpath = Server.MapPath("~/Content/" + Packets[i]);
                string cnt = File.ReadAllText(splitpath);

                //Encrypting each DataBlocks
          
                string enccontent = cry.encrypt(cnt, skey);
                //  ekeyList.Add(ekey);
                File.WriteAllText(encpath, enccontent);

            }

            //Calculating idSum for blocks

            int idSum = 0;
            for (int i = 0; i < 10; i++)
            {
                string pKTPATH = Server.MapPath("~/encrypt/" + Packets[i]);
                string fragmentContent = System.IO.File.ReadAllText(pKTPATH);
                int hashvalue = cry.idSumHash(fragmentContent, 99);
                idSum = idSum + hashvalue;
            }

            //Strorage verification Checking

            ECDSA_Algorithm ec = new ECDSA_Algorithm();
            string skey_cloud = db.extscalr("select skey from cloud_Credential ");
            string b = ec.GenerateSignature (skey_cloud, idSum.ToString());



           



                //Storing  idSum for blocks
                db.extnon("insert into upload values('" + filename + "','" + Session["user"] + "','" + DateTime.Now.ToString("dd-MM-yyyy") + "','" + idSum + "','"+b.ToString()+"')");


                //Calculating hashSum for blocks

                string fid = db.extscalr("select max(fileid) from upload");
                for (int i = 0; i < 10; i++)
                {
                    string pKTPATH = Server.MapPath("~/encrypt/" + Packets[i]);
                    string fragmentContent = System.IO.File.ReadAllText(pKTPATH);
                    int hashvalue = cry.sfoldHash1(fragmentContent, 99);
                    int hashvalue2 = cry.sfoldHash2(fragmentContent, 99);
                    int hashvalue3 = cry.sfoldHash3(fragmentContent, 99);
                    int hashSum = hashvalue + hashvalue2 + hashvalue3;

                    db.extnon("insert into split values ('" + fid + "','" + filename + "','" + "~/encrypt/" + Packets[i] + "','" + hashvalue + "','" + hashvalue2 + "','" + hashvalue3 + "','" + hashSum + "')");

                    string bitArray = db.extscalr("select bitArray from BitArray");
                    string[] ar = bitArray.Split(',');

                    string h1 = ar[hashvalue];
                    int H1 = int.Parse(h1);
                    H1++;
                    ar[hashvalue] = H1.ToString();

                    string h2 = ar[hashvalue2];
                    int H2 = int.Parse(h2);
                    H2++;
                    ar[hashvalue2] = H2.ToString();

                    string h3 = ar[hashvalue3];
                    int H3 = int.Parse(h3);
                    H3++;
                    ar[hashvalue3] = H3.ToString();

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




                    //      string newBitArray = ar.ToString();
                    db.extnon("update BitArray set bitArray='" + bitar + "'");



                }
                TextBox1.Text = "";
                ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('Upload Successfull')</script>");
           
        }
        else
        {
            ClientScript.RegisterStartupScript(GetType(), "msgbox", "<script>alert('Please upload any File!!')</script>");

        }

    }



    public bool SplitFile(string SourceFile, int nNoofFiles, string filename)
    {
        bool Split = false;
        try
        {
            FileStream fs = new FileStream(SourceFile, FileMode.Open, FileAccess.Read);
            int SizeofEachFile = (int)Math.Ceiling((double)fs.Length / nNoofFiles);

            for (int i = 0; i < nNoofFiles; i++)
            {
                string baseFileName = filename;
                string Extension = Path.GetExtension(SourceFile);

                FileStream outputFile = new FileStream(Path.GetDirectoryName(SourceFile) + "\\" + filename + "." +
                    i.ToString().PadLeft(2, Convert.ToChar("0")) + Extension, FileMode.Create, FileAccess.Write);

                //    mergeFolder = Path.GetDirectoryName(Server.MapPath(SourceFile));
                //    Session["merg"] = mergeFolder;

                int bytesRead = 0;
                byte[] buffer = new byte[SizeofEachFile];

                if ((bytesRead = fs.Read(buffer, 0, SizeofEachFile)) > 0)
                {
                    outputFile.Write(buffer, 0, bytesRead);
                    //outp.Write(buffer, 0, BytesRead);

                    string packet = baseFileName + "." + i.ToString().PadLeft(2, Convert.ToChar("0")) + Extension.ToString();
                    Packets.Add(packet);
                }

                outputFile.Close();

            }
            fs.Close();

        }
        catch (Exception Ex)
        {
            throw new ArgumentException(Ex.Message);
        }

        return Split;
    }
}