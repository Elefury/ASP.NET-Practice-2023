using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Services;
using System.Runtime.Serialization;
using System.Text;
using System.Data.SqlClient;

namespace WebApplication4
{
    /// <summary>
    /// Сводное описание для WebService1
    /// </summary>
    [WebService(Namespace = "http://tempuri.org/")]
    [WebServiceBinding(ConformsTo = WsiProfiles.BasicProfile1_1)]
    [System.ComponentModel.ToolboxItem(false)]
    // Чтобы разрешить вызывать веб-службу из скрипта с помощью ASP.NET AJAX, раскомментируйте следующую строку. 
    // [System.Web.Script.Services.ScriptService]
    public class WebService1
    {

        public class Customer /*можно называть по-своему*/
        {

            public int ID /*эти элементы можно называть по-своему*/
            {
                get;
                set;
            }


            public string Surname
            {
                get;
                set;
            }

            public string Name
            {
                get;
                set;
            }


            public string Patronymic
            {
                get;
                set;
            }


            public string Birthdate
            {
                get;
                set;
            }
        }

        [WebMethod]
        public string HelloWorld()
        {
            return "Привет всем!";
        }

        [WebMethod]
        public List<Customer> GetCustomers()
        {
            List<Customer> list = new List<Customer>();
            string str = System.Configuration.ConfigurationManager.ConnectionStrings["AsmxDB"].ConnectionString;
            using (SqlConnection con = new SqlConnection(@"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=C:\Users\rusla\source\repos\WebApplication4\WebApplication4\App_Data\TradeCompanyDB.mdf;Integrated Security=True"))
            {
                SqlCommand com = new SqlCommand("Select * from Customers", con);
                con.Open();
                SqlDataReader r = com.ExecuteReader();
                while (r.Read())
                {
                    Customer c = new Customer();
                    c.ID = (int)r["ID"];
                    c.Name = r["Name"].ToString();
                    c.Surname = r["Surname"].ToString();
                    c.Patronymic = r["Patronymic"].ToString();
                    c.Birthdate = r["Birthdate"].ToString();
                    list.Add(c);
                }
            }
            return list;
        }
    }
}
