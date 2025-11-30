using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace registr
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Dictionary<string, string> list = new Dictionary<string, string>();
            list.Add("Ivan", "123");
            list.Add("Oleg", "345");
            list.Add("Maxim", "654");

            if (list.ContainsKey(TextBox2.Text))
            {
                if (list[TextBox2.Text] == TextBox3.Text)
                {
                    Response.Redirect("WebForm3.aspx");
                }
                else
                {
                    Label3.Text = "Неверный пароль";
                }
            }
            else
            {
                Label3.Text = "Нет такого логина";
            }
        }
    }
}