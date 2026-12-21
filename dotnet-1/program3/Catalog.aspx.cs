using System;
using program3.Data;

namespace program3
{
    public partial class Catalog : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var phones = MobilePhoneData.GetMobilePhones();
                rptCatalog.DataSource = phones;
                rptCatalog.DataBind();
            }
        }
    }
}
