using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Poshak_e_Labas
{
    public partial class Poshak_e_libas : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvProducts.DataBind();
            }
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            // Field validation check
            if (string.IsNullOrWhiteSpace(txtProductName.Text) ||
                string.IsNullOrWhiteSpace(txtCategory.Text) ||
                string.IsNullOrWhiteSpace(txtFabricType.Text) ||
                string.IsNullOrWhiteSpace(txtPrice.Text) ||
                string.IsNullOrWhiteSpace(txtStock.Text))
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please fill in all fields before saving!";
                return;
            }

            try
            {
                string connStr = ConfigurationManager.ConnectionStrings["BridalDBConnectionString"].ConnectionString;

                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string query = "INSERT INTO BridalProducts (ProductName, Category, FabricType, Price, StockQuantity) " +
                                   "VALUES (@ProductName, @Category, @FabricType, @Price, @StockQuantity)";

                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@ProductName", txtProductName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Category", txtCategory.Text.Trim());
                        cmd.Parameters.AddWithValue("@FabricType", txtFabricType.Text.Trim());
                        cmd.Parameters.AddWithValue("@Price", Convert.ToDecimal(txtPrice.Text.Trim()));
                        cmd.Parameters.AddWithValue("@StockQuantity", Convert.ToInt32(txtStock.Text.Trim()));

                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }

                // Clear input fields
                txtProductName.Text = string.Empty;
                txtCategory.Text = string.Empty;
                txtFabricType.Text = string.Empty;
                txtPrice.Text = string.Empty;
                txtStock.Text = string.Empty;

                // Refresh GridView records
                gvProducts.DataBind();

                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Product saved successfully!";
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error saving product: " + ex.Message;
            }
        }
    }
}