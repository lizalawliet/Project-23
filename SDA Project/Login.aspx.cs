using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string query = "SELECT COUNT(*) FROM Register WHERE UserName = @UserName AND Password = @Password";

        using (SqlConnection con = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True"))
        {
            con.Open();

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@UserName", txtUsername.Text);
                cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                int count = Convert.ToInt32(cmd.ExecuteScalar());

                if (count > 0)
                {
                    if (txtUsername.Text.ToLower().Contains("dr."))
                    {
                        Response.Redirect("DoctorDashboard.aspx"); 
                    }
                    else
                    {
                        Response.Redirect("Dashboard.aspx"); 
                    }
                }
                else
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Invalid username or password.');", true);
                }
            }
        }
    }

}
