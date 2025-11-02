using BLL_Register;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

public partial class Doctor : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        gvDoctors.DataSource = obj.SelectData();
        gvDoctors.DataBind();
    }
    BusinessLayer_Doctor obj = new BusinessLayer_Doctor();
    protected void btnAddDoctor_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtLicense.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Doctor License Number.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtName.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Doctor Name.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtPhone.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Doctor Phone Number.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtEmail.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Doctor Email.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtAddress.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Doctor Address.');", true);

        }
        else
        {
        string query = "SELECT COUNT(*) FROM Doctor WHERE License = @License ";
        SqlConnection con = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");
        con.Open();
        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@License", txtLicense.Text);

        int count = Convert.ToInt32(cmd.ExecuteScalar());
        if (count > 0)
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('License already exist.');", true);
            
        }
        else
        {
            obj.InserUser(txtLicense.Text, txtName.Text, txtPhone.Text, txtEmail.Text, TxtSpecialization.Text , txtAddress.Text);
            gvDoctors.DataSource = obj.SelectData();
            gvDoctors.DataBind();
        }
        txtLicense.Text = "";
        txtName.Text = "";
        txtPhone.Text = "";
        txtEmail.Text = "";
        TxtSpecialization.Text = "";
        txtAddress.Text = "";

        }
        
        
    }

    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string searchTerm = txtSearch.Text.Trim();

        SqlConnection con = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");

        string query = "SELECT * FROM Doctor";

        if (!string.IsNullOrEmpty(searchTerm))
        {
            query += " WHERE License LIKE @License";
        }

        SqlCommand cmd = new SqlCommand(query, con);

        if (!string.IsNullOrEmpty(searchTerm))
        {
            cmd.Parameters.AddWithValue("@License", "%" + searchTerm + "%");
        }

        SqlDataAdapter da = new SqlDataAdapter(cmd);
        DataTable dt = new DataTable();
        da.Fill(dt);

        gvDoctors.DataSource = dt;
        gvDoctors.DataBind();
    }

    
    }


