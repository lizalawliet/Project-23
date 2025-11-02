using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;
using BLL_Register;

public partial class Patients : System.Web.UI.Page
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


    protected void btnEditSelected_Click(object sender, EventArgs e)
    {
        Response.Redirect("Appointment.aspx");
    }

    protected void btnDeleteSelected_Click(object sender, EventArgs e)
    {

        foreach (GridViewRow row in gvPatients.Rows)
        {
            CheckBox chkSelect = (CheckBox)row.FindControl("chkSelect");

            if (chkSelect != null && chkSelect.Checked)
            {
                string patientID = row.Cells[1].Text; 

                using (SqlConnection con = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True"))
                {
                    string query = "DELETE FROM Appointment WHERE ID = @ID";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@ID", patientID);

                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }
            }
        }
        BindGridView();
    }
}
