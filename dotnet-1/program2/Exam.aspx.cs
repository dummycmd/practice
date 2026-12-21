using System;
using System.Web.UI;

namespace program2
{
    public partial class Exam : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Ensure the user is logged in
            if (Session["username"] == null)
            {
                Response.Redirect("Login.aspx");
            }
            else if (!IsPostBack)
            {
                lblUser.Text = Session["username"].ToString();
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            int score = 0;

            // Correct answers: Q1 = B, Q2 = B
            if (rblQ1.SelectedValue == "B") score++;
            if (rblQ2.SelectedValue == "B") score++;

            // Display Result
            lblResult.Text = $"Your score is: {score} out of 2.";

            // Hide questions after submission
            pnlQuestions.Visible = false;
        }
    }
}
