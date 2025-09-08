using System;
using System.Collections.Generic;
using System.Linq;
using System.Security.Cryptography.X509Certificates;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.OleDb;

public partial class GridWiewBind : System.Web.UI.Page
{
    private int sum;
    private DataSet GetData()
    {
        BankingService bankingService = new BankingService();
        return bankingService.GetUser();
    }
    private void PopulateGrid()
    {
        GridView1.DataSource = GetData();
        GridView1.DataBind();
    }
    protected void Page_Load(object sender, EventArgs e)
    {
        if(!Page.IsPostBack)
        {
            PopulateGrid();
        }
        sum = 0;
       
    }

    protected void GridView1_Sorting(object sender, GridViewSortEventArgs e)
    {
        DataSet ds = GetData();
        DataView dataView = new DataView(ds.Tables[0]);
        dataView.Sort = e.SortExpression;
        GridView1.DataSource= dataView;
        GridView1.DataBind();
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if(e.CommandName == "shownumber")
        {
            object row = e.CommandArgument;
            Label1.Text = row.ToString();
            int rownum = Convert.ToInt32(row);
            Label2.Text = ((GridView)sender).Rows[rownum].Cells[1].Text + "" + ((GridView)sender).Rows[rownum].Cells[2].Text;
        }
    }

    protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
    {
        GridView1.EditIndex = e.NewEditIndex;
        PopulateGrid();
    }


    protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        GridView1.EditIndex = -1;
        PopulateGrid();
    }
}