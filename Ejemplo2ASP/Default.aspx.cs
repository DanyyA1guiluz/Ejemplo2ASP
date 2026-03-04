using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Ejemplo2ASP
{
    public partial class _Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string zipCode = txtZipCode.Text;
                string phone = txtPhone.Text;

                // Aquí puedes guardar en base de datos
                // o mostrar mensaje de confirmación

                Response.Write("<script>alert('Customer saved successfully!');</script>");
            }
        }
    }
}