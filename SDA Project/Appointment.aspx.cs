using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BLL_Register;

public partial class Patients : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    BusinessLayer_Appointment obj = new BusinessLayer_Appointment();
    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(TxtID.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Patient ID.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtName.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Patient Name.');", true);
            return;
        }
        if (string.IsNullOrEmpty(txtAge.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Patient Age.');", true);
            return;
        }
        if (string.IsNullOrEmpty(ddlGender.SelectedValue))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Select Patient Gender.');", true);
            return;
        }
        if (string.IsNullOrEmpty(TxtPhNo.Text))
        {
            ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Enter Patient Phone Number.');", true);
            return;
        }
       
        obj.InserUser(TxtID.Text, txtName.Text, txtAge.Text, ddlGender.SelectedValue, txtWeight.Text, TxtPhNo.Text ,txtDateTime.Text);
        Response.Redirect("Patients.aspx");
        TxtID.Text = "";
        txtName.Text = "";
        txtAge.Text = "";
        ddlGender.SelectedValue = "";
        txtWeight.Text = "";
        TxtPhNo.Text = "";
        txtDateTime.Text = "";
    }
}