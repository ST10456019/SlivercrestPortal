using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SilvercrestPortal
{
    public partial class Default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Page load logic if needed
        }

        protected void btnLecturer_Click(object sender, EventArgs e)
        {
            // Redirect to Lecturer Claims Form
            Response.Redirect("LecturerClaimsForm.aspx");
        }

        protected void btnCoordinator_Click(object sender, EventArgs e)
        {
            // Redirect to Coordinator Dashboard
            Response.Redirect("CoordinatorDashboard.aspx");
        }

        protected void btnManager_Click(object sender, EventArgs e)
        {
            // Redirect to Academic Manager Dashboard
            Response.Redirect("AcademicManagerDashboard.aspx");
        }
    }
}