using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Blog
{
    public partial class Create : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string cs = ConfigurationManager.ConnectionStrings["MyDbConn"].ConnectionString;

            // 1. Check if a file was actually uploaded
            if (ci_img.HasFile)
            {
                // 2. Define the folder path and get the filename
                string fileName = Path.GetFileName(ci_img.FileName);
                string folderPath = Server.MapPath("~/Services/Images/");

                // Ensure the directory exists
                if (!Directory.Exists(folderPath)) Directory.CreateDirectory(folderPath);

                // 3. Save the file to the server folder
                string savePath = Path.Combine(folderPath, fileName);
                ci_img.SaveAs(savePath);

                // 4. Save the relative path string to the database
                string dbImagePath = "Services/Images/" + fileName;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "INSERT INTO Blog_Page (Title, Author, Content, Content_Image, Genre) VALUES (@Title, @Author, @Content, @Content_Image, @Genre)";
                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@Title", title_txt.Text);
                    cmd.Parameters.AddWithValue("@Author", author_txt.Text);
                    cmd.Parameters.AddWithValue("@Content", content_txt.Text);
                    cmd.Parameters.AddWithValue("@Content_Image", dbImagePath); 
                    cmd.Parameters.AddWithValue("@Genre", DropDownList1.SelectedItem.Text);

                    con.Open();
                    cmd.ExecuteNonQuery();

                    Label5.Text = "Post Created Successfully!";
                    Label5.ForeColor = System.Drawing.Color.Green;
                    Label7.Text = "Successful!";
                }
            }
            else
            {
                Label5.Text = "Please select an image.";
                Label5.ForeColor = System.Drawing.Color.Red;
            }

           
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {
            string selectedText = DropDownList1.SelectedItem.Text;
            string selectedValue = DropDownList1.SelectedValue;
            int selectedIndex = DropDownList1.SelectedIndex;

            Label4.Text = $"Selected Text: {selectedText}, Selected Value: {selectedValue}, Index: {selectedIndex}";
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("Home.aspx");
        }
    }
}