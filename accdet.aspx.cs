using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class accdet : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["GENBASE_GOLD"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadData(null, null, null);   // load all data first
        }
    }

    // searchText can be null, fromDate/toDate can be null
    private void LoadData(string searchText, DateTime? fromDate, DateTime? toDate)
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = "SELECT accode, curr, doctype, docno, currname, docdate FROM accdet WHERE 1=1";

            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            if (!string.IsNullOrEmpty(searchText))
            {
                query += " AND (accode LIKE @s OR docno LIKE @s OR currname LIKE @s OR doctype LIKE @s OR curr LIKE @s)";
                cmd.Parameters.AddWithValue("@s", "%" + searchText + "%");
            }

            if (fromDate.HasValue)
            {
                query += " AND docdate >= @fromDate";
                cmd.Parameters.AddWithValue("@fromDate", fromDate.Value);
            }

            if (toDate.HasValue)
            {
                query += " AND docdate <= @toDate";
                cmd.Parameters.AddWithValue("@toDate", toDate.Value);
            }

            query += " ORDER BY docdate DESC";
            cmd.CommandText = query;

            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);

            GridAcc.DataSource = dt;
            GridAcc.DataBind();

            lblFooter.Text = "Total Records: " + dt.Rows.Count;
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        string search = txtSearch.Text.Trim();
        DateTime fromDateValue;
        DateTime toDateValue;
        DateTime? fromDate = null;
        DateTime? toDate = null;

        if (DateTime.TryParse(txtFrom.Text, out fromDateValue))
        {
            fromDate = fromDateValue;
        }

        if (DateTime.TryParse(txtTo.Text, out toDateValue))
        {
            toDate = toDateValue;
        }

        LoadData(search, fromDate, toDate);
    }
}
