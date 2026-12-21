using System;
using System.Web.UI;

namespace program2
{
    public partial class Login : Page
    {
        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Simple demo credentials (you can connect to DB later)
            if (username == "student" && password == "1234")
            {
                // Store username in Session
                Session["username"] = username;

                // Redirect to Exam Page
                Response.Redirect("Exam.aspx");
            }
            else
            {
                lblMessage.Text = "Invalid username or password. Try again.";
            }
        }
    }
}
