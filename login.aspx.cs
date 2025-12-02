using System;

public partial class login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        string u = txtUser.Text.Trim();
        string p = txtPass.Text.Trim();

        if (u == "admin" && p == "admin")
        {
            Response.Redirect("dashboard.aspx");
        }
        else
        {
            lblMsg.Text = "Invalid Username or Password!";
        }
    }
}
