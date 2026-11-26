using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;
using System.Data.SqlClient;


namespace Portfolio_Task
{
    public class ConnectionClass
    {
        SqlConnection con;

        public ConnectionClass()
        {
            con = new SqlConnection(@"Data Source=LAPTOP-AIRBIC8I\SQLEXPRESS02;Initial Catalog=Portfolio_DB;Integrated Security=True");
        }

        // INSERT / UPDATE / DELETE
        public int Fn_NonQuery(string query)
        {
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            int i = cmd.ExecuteNonQuery();
            con.Close();
            return i;
        }

        // returns a single value
        public string Fn_Scalar(string query)
        {
            SqlCommand cmd = new SqlCommand(query, con);
            con.Open();
            object result = cmd.ExecuteScalar();
            con.Close();
            return result == null ? "" : result.ToString();
        }

        // returns a table of rows
        public DataTable Fn_Table(string query)
        {
            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);
            return dt;
        }
    }
}