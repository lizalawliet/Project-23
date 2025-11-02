using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Data.SqlClient;
using System.Data;

namespace DAL_Register
{
    public class DataLayer_Register
    {
        SqlConnection sqlcon = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");

        public void InserData(string UserName, string Email, string Password)
        {
            string query = "INSERT INTO Register (UserName, Email, Password) VALUES (@UserName, @Email, @Password)";
            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@UserName", UserName);
            cmd.Parameters.AddWithValue("@Email", Email);
            cmd.Parameters.AddWithValue("@Password", Password);
            sqlcon.Open();
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public object SelectData()
        {
            SqlDataAdapter sqladp = new SqlDataAdapter("SELECT * FROM Register", sqlcon);
            DataTable dt = new DataTable();
            sqladp.Fill(dt);
            return dt;
        }
    }

    public class DataLayer_Appointment
    {
        SqlConnection sqlcon = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");

        public void InserData(string ID, string Name, string Age, string Gender, string Weight, string PhNo, string DateTime)
        {
            string query = "INSERT INTO Appointment (ID, Name, Age, Gender, Weight, PhNo, DateTime) VALUES (@ID, @Name, @Age, @Gender, @Weight, @PhNo, @DateTime)";
            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@ID", ID);
            cmd.Parameters.AddWithValue("@Name", Name);
            cmd.Parameters.AddWithValue("@Age", Age);
            cmd.Parameters.AddWithValue("@Gender", Gender);
            cmd.Parameters.AddWithValue("@Weight", Weight);
            cmd.Parameters.AddWithValue("@PhNo", PhNo);
            cmd.Parameters.AddWithValue("@DateTime", DateTime);
            sqlcon.Open();
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public object SelectData()
        {
            SqlDataAdapter sqladp = new SqlDataAdapter("SELECT * FROM Appointment", sqlcon);
            DataTable dt = new DataTable();
            sqladp.Fill(dt);
            return dt;
        }
    }

    public class DataLayer_Doctor
    {
        SqlConnection sqlcon = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");

        public void InserData(string License, string Name, string Phone_Number, string Email, string Specialization, string Address)
        {
            string query = "INSERT INTO Doctor (License ,Name, Phone_Number, Email, Specialization, Address) VALUES (@License, @Name, @Phone_Number, @Email, @Specialization, @Address)";
            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@License", License);
            cmd.Parameters.AddWithValue("@Name", Name);
            cmd.Parameters.AddWithValue("@Phone_Number", Phone_Number);
            cmd.Parameters.AddWithValue("@Email", Email);
            cmd.Parameters.AddWithValue("@Specialization", Specialization);
            cmd.Parameters.AddWithValue("@Address", Address);
            sqlcon.Open();
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public object SelectData()
        {
            SqlDataAdapter sqladp = new SqlDataAdapter("SELECT * FROM Doctor", sqlcon);
            DataTable dt = new DataTable();
            sqladp.Fill(dt);
            return dt;
        }
    }

    public class DataLayer_Medicine
    {
        SqlConnection sqlcon = new SqlConnection("Data Source=DESKTOP-8TRFKH5;Initial Catalog=Project;Integrated Security=True");

        public void InserData(string MedicineName, string BatchNo, string Quantity, string Price)
        {
            string query = "INSERT INTO Medicine (MedicineName ,BatchNo, Quantity, Price) VALUES (@MedicineName, @BatchNo, @Quantity, @Price)";
            SqlCommand cmd = new SqlCommand(query, sqlcon);
            cmd.Parameters.AddWithValue("@MedicineName", MedicineName);
            cmd.Parameters.AddWithValue("@BatchNo", BatchNo);
            cmd.Parameters.AddWithValue("@Quantity", Quantity);
            cmd.Parameters.AddWithValue("@Price", Price);
            sqlcon.Open();
            cmd.ExecuteNonQuery();
            sqlcon.Close();
        }
        public object SelectData()
        {
            SqlDataAdapter sqladp = new SqlDataAdapter("SELECT * FROM Medicine", sqlcon);
            DataTable dt = new DataTable();
            sqladp.Fill(dt);
            return dt;
        }
    }
}
