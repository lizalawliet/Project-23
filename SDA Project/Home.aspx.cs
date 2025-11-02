using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Home : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void Login_Click(object sender, EventArgs e)
    {
        Response.Redirect("http://localhost:49951/Login.aspx");
    }

    protected void Register_Click(object sender, EventArgs e)
    {
        Response.Redirect("http://localhost:49951/Register.aspx");
    }
}