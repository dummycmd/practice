using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace program4
{
    public partial class OnlineForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Nothing needed here for now
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // Read user inputs
            string firstName = txtfirstname.Text.Trim();
            string lastName = txtlastname.Text.Trim();
            string contact = txtcontact.Text.Trim();
            string address = txtaddress.Text.Trim();
            string city = txtcity.Text.Trim();
            string state = txtstate.Text.Trim();
            string username = txtusername.Text.Trim();
            string password = txtpassword.Text.Trim();
            string confirmPassword = txtconfirmpassword.Text.Trim();

            // Basic validation
            if (string.IsNullOrEmpty(firstName) || string.IsNullOrEmpty(lastName) || string.IsNullOrEmpty(username))
            {
                error.Text = "Please fill in all required fields (First Name, Last Name, Username).";
                success.Text = "";
                return;
            }

            if (password != confirmPassword)
            {
                error.Text = "Passwords do not match.";
                success.Text = "";
                return;
            }

            // Create user object
            User user = new User
            {
                FirstName = firstName,
                LastName = lastName,
                Contact = contact,
                Address = address,
                City = city,
                State = state,
                Username = username
            };

            // Retrieve user list from ViewState
            List<User> users = ViewState["Users"] as List<User>;
            if (users == null)
            {
                users = new List<User>();
            }
            users.Add(user);
            ViewState["Users"] = users;

            // Bind data to GridView
            gvUserDetails.DataSource = users;
            gvUserDetails.DataBind();

            // Show success message
            success.Text = "Registration successful! User added below.";
            error.Text = "";

            // Clear form
            txtfirstname.Text = "";
            txtlastname.Text = "";
            txtcontact.Text = "";
            txtaddress.Text = "";
            txtcity.Text = "";
            txtstate.Text = "";
            txtusername.Text = "";
            txtpassword.Text = "";
            txtconfirmpassword.Text = "";
        }
    }

    [Serializable]
    public class User
    {
        public string FirstName { get; set; }
        public string LastName { get; set; }
        public string Contact { get; set; }
        public string Address { get; set; }
        public string City { get; set; }
        public string State { get; set; }
        public string Username { get; set; }
    }
}
