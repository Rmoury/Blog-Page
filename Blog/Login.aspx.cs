using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Blog
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

            // Use 'using' blocks to automatically close the connection and command
            using (SqlConnection con = new SqlConnection(cs))
            {
                // COUNT(*) is efficient for a simple existence check
                string query = "SELECT COUNT(*) FROM AdminRegistoration WHERE Name=@u AND Password=@p";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    // Parameters prevent SQL Injection attacks
                    cmd.Parameters.AddWithValue("@u", Name_txt.Text.Trim());
                    cmd.Parameters.AddWithValue("@p", Pass_txt.Text); // In 2025, compare hashes here instead!

                    try
                    {
                        con.Open();
                        // ExecuteScalar returns the first column of the first row (the count)
                        int count = Convert.ToInt32(cmd.ExecuteScalar());

                        if (count == 1)
                        {
                            Session["user"] = Name_txt.Text.Trim();
                            Response.Redirect("Create.aspx");
                        }
                        else
                        {
                            lblMsg.Text = "Invalid Username or Password";
                        }
                    }
                    catch (Exception ex)
                    {
                        // Log the error (do not show raw database errors to the user)
                        lblMsg.Text = "A system error occurred. Please try again later.";
                    }
                }
            }
        }
    }
}