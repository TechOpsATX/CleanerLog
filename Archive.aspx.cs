using System;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Cleaner_Log
{
    public partial class Archive : Page
    {
        private string connectionString = "Data Source=GLDDS91007;Initial Catalog=OpsFloorDB;Integrated Security=True;Encrypt=True;TrustServerCertificate=True";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadGridView();
            }
        }

        private void LoadGridView()
        {
            string query = "SELECT [ID], [Employee], [Basket], [Recipe], [DateTime], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12], [13], [14], [15], [16], [17], [18], [19], [20], [21], [22], [23], [24], [25], [26], [27], [28], [29], [30] FROM [OpsFloorDB].[dbo].[Cleaner_Log] ORDER BY [DateTime] DESC";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable table = new DataTable();
                            adapter.Fill(table);
                            gvArchive.DataSource = table;
                            gvArchive.DataBind();
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle any exceptions
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string query = "SELECT [ID], [Employee], [Basket], [Recipe], [DateTime], [1], [2], [3], [4], [5], [6], [7], [8], [9], [10], [11], [12], [13], [14], [15], [16], [17], [18], [19], [20], [21], [22], [23], [24], [25], [26], [27], [28], [29], [30] FROM [OpsFloorDB].[dbo].[Cleaner_Log] WHERE [ID] LIKE @Search OR [Employee] LIKE @Search OR [Basket] LIKE @Search OR [Recipe] LIKE @Search OR [1] LIKE @Search OR [2] LIKE @Search OR [3] LIKE @Search OR [4] LIKE @Search OR [5] LIKE @Search OR [6] LIKE @Search OR [7] LIKE @Search OR [8] LIKE @Search OR [9] LIKE @Search OR [10] LIKE @Search OR [11] LIKE @Search OR [12] LIKE @Search OR [13] LIKE @Search OR [14] LIKE @Search OR [15] LIKE @Search OR [16] LIKE @Search OR [17] LIKE @Search OR [18] LIKE @Search OR [19] LIKE @Search OR [20] LIKE @Search OR [21] LIKE @Search OR [22] LIKE @Search OR [23] LIKE @Search OR [24] LIKE @Search OR [25] LIKE @Search OR [26] LIKE @Search OR [27] LIKE @Search OR [28] LIKE @Search OR [29] LIKE @Search OR [30]   LIKE @Search ORDER BY [DateTime] DESC";

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    connection.Open();

                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        command.Parameters.AddWithValue("@Search", "%" + txtSearch.Text + "%");

                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            DataTable table = new DataTable();
                            adapter.Fill(table);
                            gvArchive.DataSource = table;
                            gvArchive.DataBind();

                            Page.ClientScript.RegisterStartupScript(this.GetType(), "HighlightRows", $"highlightRows('{txtSearch.Text}');", true);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Handle any exceptions
            }
        }

        protected void btnClearSearch_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            gvArchive.DataSource = null;
            gvArchive.DataBind();
            Page.ClientScript.RegisterStartupScript(this.GetType(), "ClearHighlighting", "clearHighlighting();", true);
            LoadGridView();
        }
    }
}