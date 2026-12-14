using System;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Lab4
{
    public partial class Registration : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // Prevents the jQuery ScriptResourceMapping error
            UnobtrusiveValidationMode = UnobtrusiveValidationMode.None;
        }

        protected void cvUsername_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = args.Value.Length >= 5;
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            lblMessage.Text = Page.IsValid ? "Registration successful!" : "";
        }
    }
}