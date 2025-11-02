using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL_Register;
using System.Data;
using System.Data.SqlClient;

public partial class Medicine : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            gvMedicineStock.DataSource = obj.SelectData();
            gvMedicineStock.DataBind();
        }
    }
    BusinessLayer_Medicine obj = new BusinessLayer_Medicine();
    protected void btnAddMedicine_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtMedicineName.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Medicine Name.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtBatchNo.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Batch Number.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtQuantity.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Quantity.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtPrice.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Medicine Price.');", true);
            return;
        }

        obj.InserUser(txtMedicineName.Text, txtBatchNo.Text, txtQuantity.Text,  txtPrice.Text);
        gvMedicineStock.DataSource = obj.SelectData();
        gvMedicineStock.DataBind();
        txtMedicineName.Text = "";
        txtBatchNo.Text = "";
        txtQuantity.Text = "";
        txtPrice.Text = "";
    }

    protected void btnDelete_Click(object sender, EventArgs e)
    {
        foreach (GridViewRow row in gvMedicineStock.Rows)
        {
            CheckBox chkSelect = (CheckBox)row.FindControl("chkSelect");

            if (chkSelect != null && chkSelect.Checked)
            {
                string Medicine = row.Cells[2].Text;

                using (SqlConnection con = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True"))
                {
                    string query = "DELETE FROM Medicine WHERE BatchNo = @BatchNo";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@BatchNo", Medicine);

                        con.Open();
                        cmd.ExecuteNonQuery();
                        con.Close();
                    }
                }
            }
        }
        gvMedicineStock.DataSource = obj.SelectData();
        gvMedicineStock.DataBind();
    }
}