using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data.Sql;


public partial class Bills : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnGenerateBill_Click(object sender, EventArgs e)
    {
    if (string.IsNullOrEmpty(txtPatientID.Text) || string.IsNullOrEmpty(txtPatientName.Text) ||
        string.IsNullOrEmpty(txtRoomFee.Text) || string.IsNullOrEmpty(txtMedicineBill.Text) ||
        string.IsNullOrEmpty(txtBillDate.Text))
    {
        ClientScript.RegisterStartupScript(this.GetType(), "alert", "alert('Please fill in all fields.');", true);
        return;
    }

    decimal roomFee = Convert.ToDecimal(txtRoomFee.Text);
    decimal medicineBill = Convert.ToDecimal(txtMedicineBill.Text);
    decimal totalAmount = roomFee + medicineBill;  

        Response.Redirect("BillDetail.aspx?patientID=" + txtPatientID.Text + "&patientName=" + txtPatientName.Text + "&billDate=" + txtBillDate.Text + "&roomFee=" + roomFee + " &medicineBill=" + medicineBill + "&totalAmount=" + totalAmount);






     }

    
}