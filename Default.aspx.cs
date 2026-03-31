using System;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Cleaner_Log
{
    public partial class _Default : Page
    {
        private string connectionString = "Data Source=GLDDS91007;Initial Catalog=OpsFloorDB;Integrated Security=True;Encrypt=True;TrustServerCertificate=True";
        private int currentRecord = 1;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ClearForm();
                currentRecord = GetNewRecordId();
                Session["CurrentID"] = currentRecord;
                LoadRecord();
                UpdateButtonStates();
            }
            else
            {
                currentRecord = Convert.ToInt32(Session["CurrentID"]);
            }
        }

        private int GetNewRecordId()
        {
            string query = "SELECT MAX(ID) FROM Cleaner_Log";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        object result = command.ExecuteScalar();
                        return result != null ? Convert.ToInt32(result) + 1 : 1;
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "An error occurred: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return 1;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // SQL query to insert data into the database
            string query = "INSERT INTO Cleaner_Log (Employee, Basket, Recipe, [1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12], [13], [14], [15], [16], [17], [18], [19], [20], [21], [22], [23], [24], [25], DateTime, [26], [27], [28], [29], [30]) VALUES (@Employee, @Basket, @Recipe, @1, @2, @3, @4, @5, @6, @7, @8, @9, @10, @11, @12, @13, @14, @15, @16, @17, @18, @19, @20, @21, @22, @23, @24, @25, @DateTime, @26, @27, @28, @29, @30); SELECT SCOPE_IDENTITY()";

            try
            {
                // Create a new SQL connection
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Open the connection
                    connection.Open();

                    // Create a new SQL command
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        // Add parameters to the command
                        command.Parameters.AddWithValue("@Employee", txtEmployee.Text);
                        command.Parameters.AddWithValue("@Basket", txtBasket.Text);
                        command.Parameters.AddWithValue("@Recipe", ddlRecipe.SelectedValue);

                        TextBox[] textBoxes = new TextBox[] { txt1, txt2, txt3, txt4, txt5, txt6, txt7, txt8, txt9, txt10, txt11, txt12, txt13, txt14, txt15, txt16, txt17, txt18, txt19, txt20, txt21, txt22, txt23, txt24, txt25, txt26, txt27, txt28, txt29, txt30 };

                        for (int i = 0; i < textBoxes.Length; i++)
                        {
                            command.Parameters.AddWithValue($"@{i + 1}", textBoxes[i].Text ?? string.Empty);
                        }

                        command.Parameters.AddWithValue("@DateTime", DateTime.Now);

                        // Execute the command
                        object result = command.ExecuteScalar();
                        int id = result != null ? Convert.ToInt32(result) : 0;

                        // Check if any rows were affected
                        if (id > 0)
                        {
                            lblMessage.Text = "Data submitted successfully. Thank you!";
                            lblMessage.ForeColor = System.Drawing.Color.Green;

                            lblSuccessMessage.Text = "Record submitted successfully!";
                            lblSuccessMessage.Visible = true;

                            ScriptManager.RegisterStartupScript(this, typeof(string), "HideMessage", "setTimeout(function(){ document.getElementById('" + lblSuccessMessage.ClientID + "').style.display = 'none'; }, 5000);", true);

                            currentRecord = id; // Update currentRecord with the ID of the recently submitted record
                            Session["CurrentID"] = id;
                            UpdateButtonStates();

                            ClearForm();
                        }
                        else
                        {
                            lblMessage.Text = "No rows were affected.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle any exceptions
                lblMessage.Text = "An error occurred: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        protected void btnPrevious_Click(object sender, EventArgs e)
        {
            int previousID = GetPreviousID(currentRecord);

            if (previousID > 0)
            {
                currentRecord = previousID;
                Session["CurrentID"] = currentRecord;
                LoadRecord();
                UpdateButtonStates();
            }
            else
            {
                lblMessage.Text = "No previous records.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                btnPrevious.Enabled = false;
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            int nextID = GetNextID(currentRecord);

            if (nextID > 0)
            {
                currentRecord = nextID;
                Session["CurrentID"] = currentRecord;
                LoadRecord();
                UpdateButtonStates();
            }
            else
            {
                // Navigate to a new record
                currentRecord = GetNewRecordId();
                Session["CurrentID"] = currentRecord;
                ClearForm();
                UpdateButtonStates();
            }
        }

        private int GetPreviousID(int currentID)
        {
            string query = "SELECT MAX(ID) FROM Cleaner_Log WHERE ID < @ID";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ID", currentID);

                        object result = command.ExecuteScalar();

                        if (result == null || result == DBNull.Value)
                        {
                            return 0;
                        }
                        else
                        {
                            return Convert.ToInt32(result);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "An error occurred: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return 0;
            }
        }

        private int GetNextID(int currentID)
        {
            string query = "SELECT MIN(ID) FROM Cleaner_Log WHERE ID > @ID";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ID", currentID);

                        object result = command.ExecuteScalar();

                        if (result == null || result == DBNull.Value)
                        {
                            return GetNewRecordId(); // Return a new ID if no next record exists
                        }
                        else
                        {
                            return Convert.ToInt32(result);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = "An error occurred: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return 0;
            }
        }

        private void LoadRecord()
        {
            string query = "SELECT * FROM Cleaner_Log WHERE ID = @ID";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@ID", currentRecord);

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                txtEmployee.Text = reader["Employee"].ToString();
                                txtBasket.Text = reader["Basket"].ToString();
                                ddlRecipe.SelectedValue = reader["Recipe"].ToString();

                                TextBox[] textBoxes = new TextBox[] { txt1, txt2, txt3, txt4, txt5, txt6, txt7, txt8, txt9, txt10, txt11, txt12, txt13, txt14, txt15, txt16, txt17, txt18, txt19, txt20, txt21, txt22, txt23, txt24, txt25, txt26, txt27, txt28, txt29, txt30 };

                                for (int i = 0; i < textBoxes.Length; i++)
                                {
                                    textBoxes[i].Text = reader[$"{i + 1}"].ToString();
                                }
                            }
                            else
                            {
                                ClearForm();
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                lblMessage.Text = $"An error occurred: {ex.Message}";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void UpdateButtonStates()
        {
            try
            {
                btnPrevious.Enabled = GetPreviousID(currentRecord) > 0;
                btnNext.Enabled = true; // Always enable the next button
            }
            catch (Exception ex)
            {
                lblMessage.Text = "An error occurred: " + ex.Message;
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }
        }

        private void ClearForm()
        {
            txtEmployee.Text = string.Empty;
            txtBasket.Text = string.Empty;
            lblMessage.Text = string.Empty;
            lblSuccessMessage.Visible = false;
            TextBox[] textBoxes = new TextBox[] { txt1, txt2, txt3, txt4, txt5, txt6, txt7, txt8, txt9, txt10, txt11, txt12, txt13, txt14, txt15, txt16, txt17, txt18, txt19, txt20, txt21, txt22, txt23, txt24, txt25, txt26, txt27, txt28, txt29, txt30 };

            foreach (TextBox textBox in textBoxes)
            {
                textBox.Text = string.Empty;
            }
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            ClearForm();
        }
    }
}