unit Signup_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Login_u,
  Vcl.Imaging.pngimage, Vcl.Buttons, Math, Vcl.Imaging.jpeg;

type
  TfrmSignup = class(TForm)
    pnlWelcome: TPanel;
    imgLogo: TImage;
    lblAlready: TLabel;
    btnSignup: TButton;
    lblCreate: TLabel;
    btnClose: TBitBtn;
    edtUN: TEdit;
    edtP: TEdit;
    lblUsername: TLabel;
    lblRole: TLabel;
    lblPassword: TLabel;
    cbRole: TComboBox;
    imgSBG: TImage;
    lblPin: TLabel;
    procedure lblAlreadyClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnSignupClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSignup: TfrmSignup;

implementation

uses
  Databases_u;

{$R *.dfm}

procedure TfrmSignup.btnCloseClick(Sender: TObject);
begin
  // closes app
  Application.Terminate;
end;

procedure TfrmSignup.btnSignupClick(Sender: TObject);
var
  sUsername, sPassword, sRole: String;
  bExists: boolean;

begin
  // searches for spaces/ validaton check
  if edtUN.Text = '' then
  begin
    showmessage('Username Not Entered');
  end
  else if edtP.Text = '' then
  begin
    showmessage('Password Not Entered');
  end;

  // declares Variables
  sUsername := edtUN.Text;
  sPassword := edtP.Text;
  sRole := cbRole.Items[cbRole.ItemIndex];

  with frmData do
  begin
    // Check if the username already exists in the database
    bExists := tbllogin.Locate('Username', sUsername, []);

    if bExists then
    begin
      showmessage('This username already exists!!');
    end
    else
    begin

      // Insert the new user into the database
      tbllogin.Insert;
      tbllogin['Username'] := sUsername;
      tbllogin['Password'] := sPassword;
      tbllogin['Role'] := sRole;
      tbllogin.Post; // Save the changes to the database

      // Hide the signup form and show the login form
      self.Hide;
      frmLogin.Show;

    end;

  end;

end;

procedure TfrmSignup.lblAlreadyClick(Sender: TObject);
begin
  // goes to next form
  frmLogin.Show;
  self.Hide;
end;

end.
