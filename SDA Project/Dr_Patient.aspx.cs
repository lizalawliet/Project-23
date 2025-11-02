using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Dr_Patient : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindGridView();
        }
    }
    protected void BindGridView()
    {
        SqlConnection con = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");

        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM Appointment", con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvPatients.DataSource = dt;
        gvPatients.DataBind();
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string searchTerm = txtSearch.Text.Trim();

        SqlConnection con = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");

        string query = "SELECT * FROM Appointment";

        if (!string.IsNullOrEmpty(searchTerm))
        {
            query += " WHERE ID LIKE @SearchTerm";
        }

        SqlCommand cmd = new SqlCommand(query, con);

        if (!string.IsNullOrEmpty(searchTerm))
        {
            cmd.Parameters.AddWithValue("@SearchTerm", "%" + searchTerm + "%");
        }

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvPatients.DataSource = dt;
        gvPatients.DataBind();
    }
    protected void btnDashSelected_Click(object sender, EventArgs e)
    {
        Response.Redirect("DoctorDashboard.aspx");
    }
}