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
            GridView1.DataSource = Cache["Data"];
            GridView1.DataBind();
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            ServiceReference1.WebService1SoapClient cl = new ServiceReference1.WebService1SoapClient();
            Cache["Data"] = cl.GetCustomers();
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Cache.Remove("Data");
        }
    }
}