using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication4
{
    public partial class WebUserControl1 : System.Web.UI.UserControl
    {
        public string WCText
        {
            get { return TextBox1.Text; }
            set { TextBox1.Text = value; }
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            double a = Double.Parse(TextBox1.Text);
            double b = Double.Parse(TextBox2.Text);
            if (RadioButtonList1.SelectedIndex == 0)
            {
                Label1.Text = (a + b).ToString();
            }

            if (RadioButtonList1.SelectedIndex == 1)
            {
                Label1.Text = (a - b).ToString();
            }

            if (RadioButtonList1.SelectedIndex == 2)
            {
                Label1.Text = (a * b).ToString();
            }

            if (RadioButtonList1.SelectedIndex == 3)
            {
                Label1.Text = (a / b).ToString();
            }

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void RadioButtonList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }
    }
}