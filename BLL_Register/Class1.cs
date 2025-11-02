using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using DAL_Register;

namespace BLL_Register
{
    public class class1
    {
    }
    public class BusinessLayer_Register
    {
        DataLayer_Register obj = new DataLayer_Register();
        
        public void InserUser(string UserName, string Email, string Password)
        {
            obj.InserData(UserName, Email, Password);
        }

        public object SelectData()
        {
            return obj.SelectData();
        }
    }

    public class BusinessLayer_Appointment
    {
        DataLayer_Appointment obj = new DataLayer_Appointment();

        public void InserUser(string ID, string Name, string Age, string Gender, string Weight, string PhNo, string DateTime)
        {
            obj.InserData(ID, Name, Age, Gender, Weight, PhNo, DateTime);
        }

        public object SelectData()
        {
            return obj.SelectData();
        }
    }

    public class BusinessLayer_Doctor
    {
        DataLayer_Doctor obj = new DataLayer_Doctor();

        public void InserUser(string License, string Name, string Phone_Number, string Email, string Specialization, string Address)
        {
            obj.InserData(License, Name, Phone_Number, Email, Specialization, Address);
        }

        public object SelectData()
        {
            return obj.SelectData();
        }
    }

    public class BusinessLayer_Medicine
    {
        DataLayer_Medicine obj = new DataLayer_Medicine();

        public void InserUser(string MedicineName, string BatchNo, string Quantity, string Price)
        {
            obj.InserData(MedicineName, BatchNo, Quantity, Price);
        }

        public object SelectData()
        {
            return obj.SelectData();
        }
    }
}


