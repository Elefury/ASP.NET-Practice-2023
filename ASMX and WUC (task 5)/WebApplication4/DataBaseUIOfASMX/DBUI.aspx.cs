using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DataBaseUIOfASMX
{
    public partial class DBUI : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            ServiceReference1.WebService1SoapClient cl = new ServiceReference1.WebService1SoapClient();
            GridView1.DataSource = cl.GetCustomers();
            GridView1.DataBind();
        }
    }
}