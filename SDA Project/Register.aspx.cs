using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL_Register;

public partial class Register : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    BusinessLayer_Register obj1 = new BusinessLayer_Register();
    protected void btnRegister_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(TextBox1.Text))
        {
            lblUsername.Text = "Please Enter UserName.";
            lblUsername.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (string.IsNullOrEmpty(TextBox2.Text))
        {
            lblEmail.Text = "Please Enter Email.";
            lblEmail.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (string.IsNullOrEmpty(TextBox3.Text))
        {
            lblPassword.Text = "Please Enter Password.";
            lblPassword.ForeColor = System.Drawing.Color.Red;
            return;
        }
        if (string.IsNullOrEmpty(TextBox4.Text))
        {
            lblConfirmPassword.Text = "Please Confirm your Password.";
            lblConfirmPassword.ForeColor = System.Drawing.Color.Red;
            return;
        }
        obj1.InserUser(TextBox1.Text, TextBox2.Text, TextBox3.Text);
        Response.Redirect("http://localhost:49951/Login.aspx");
        
    }
}