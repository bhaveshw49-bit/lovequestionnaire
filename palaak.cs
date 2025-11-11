using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace CuteLoveProject
{
    public partial class SurpriseQuestion : System.Web.UI.Page
    {
        SqlConnection cn;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
            // Create connection from Web.config
            cn = new SqlConnection(ConfigurationManager.ConnectionStrings["LoveDB"].ConnectionString);
        }
      
        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                // Validate that all important fields are filled
                if (string.IsNullOrWhiteSpace(TextBox1.Text) ||
                    string.IsNullOrWhiteSpace(TextBox2.Text))
                {
                    lblMessage.Text = "Please answer all questions cutie 💗";
                    return;
                }

                // Insert Query
                string query = @"INSERT INTO LoveResponses 
                (Answer1, Answer2, Answer3, Answer4, Answer5, Answer6, Answer7, 
                 Answer8, Answer9, Answer10, Answer11, Answer12)
                 VALUES (@A1, @A2, @A3, @A4, @A5, @A6, @A7, @A8, @A9, @A10, @A11, @A12)";

                // Command setup
                cmd = new SqlCommand(query, cn);
                cmd.Parameters.AddWithValue("@A1", TextBox1.Text);
                cmd.Parameters.AddWithValue("@A2", TextBox2.Text);
                cmd.Parameters.AddWithValue("@A3", TextBox3.Text);
                cmd.Parameters.AddWithValue("@A4", TextBox4.Text);
                cmd.Parameters.AddWithValue("@A5", TextBox5.Text);
                cmd.Parameters.AddWithValue("@A6", TextBox6.Text);
                cmd.Parameters.AddWithValue("@A7", TextBox7.Text);
                cmd.Parameters.AddWithValue("@A8", TextBox8.Text);
                cmd.Parameters.AddWithValue("@A9", TextBox9.Text);
                cmd.Parameters.AddWithValue("@A10", TextBox10.Text);
                cmd.Parameters.AddWithValue("@A11", TextBox11.Text);
                cmd.Parameters.AddWithValue("@Q12", ddlDate.SelectedValue);

                // Execute query
                cn.Open();
                cmd.ExecuteNonQuery();
                cn.Close();

                lblMessage.Text = "Aww 🥰 Your answers are saved cutie! 💞";

                // Clear inputs after submit
                foreach (var control in form1.Controls)
                {
                    if (control is System.Web.UI.WebControls.TextBox tb)
                        tb.Text = string.Empty;
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "Oops 😢 something went wrong: " + ex.Message;
            }
        }
    }
}
