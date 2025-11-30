using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace registr
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Label1.Text = ListBox1.SelectedValue.ToString();
            Label2.Text = DropDownList1.SelectedValue.ToString();
            if (RadioButton1.Checked) { Label3.BackColor = System.Drawing.Color.Green; } else { Label3.BackColor = System.Drawing.Color.Red; }
            if (RadioButton2.Checked) { Label4.BackColor = System.Drawing.Color.Green; } else { Label4.BackColor = System.Drawing.Color.Red; }
            if (RadioButton3.Checked) { Label5.BackColor = System.Drawing.Color.Green; } else { Label5.BackColor = System.Drawing.Color.Red; }
            if (RadioButton4.Checked) { Label6.BackColor = System.Drawing.Color.Green; } else { Label6.BackColor = System.Drawing.Color.Red; }
            Label7.Text = RadioButtonList1.SelectedValue.ToString();
        }
    }
}