unit Login_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Databases_u,
  Vcl.Imaging.pngimage, Vcl.Buttons, Vcl.Imaging.jpeg;

type
  TfrmLogin = class(TForm)
    pnlWelcome: TPanel;
    imgLogo1: TImage;
    edtUNL: TEdit;
    edtPL: TEdit;
    lblUsername1: TLabel;
    lblPasswordlogin: TLabel;
    btnLogin: TButton;
    lblForgot: TLabel;
    lblLogin: TLabel;
    btnC: TBitBtn;
    imaLBG: TImage;
    procedure lblForgotClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure btnCClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLogin: TfrmLogin;

implementation

uses Signup_u, Coach_u, Client_u, Admin_u;

{$R *.dfm}

procedure TfrmLogin.btnCClick(Sender: TObject);
begin
  // closes appilcation
  Application.Terminate;
end;

procedure TfrmLogin.btnLoginClick(Sender: TObject);
var
  sUN, sP: String;
  s, b: boolean;

begin
  // declares variables

  sUN := edtUNL.Text;
  sP := edtPL.Text;

  // Search for Username and Password
  s := false;
  b := false;

  with frmdata do
  begin
    tblLogin.First;
    while Not tblLogin.Eof do
    begin
      if (tblLogin['Username'] = sUN) AND (tblLogin['Password'] = sP) then
      begin
        if tblLogin['Role'] = 'admin' then
        begin
          ShowMessage('Login Successful');
          frmAdmin.Show;
          frmLogin.Hide;
        end
        else if tblLogin['Role'] = 'Client' then
        begin
          ShowMessage('Login Successful');
          frmClient.Show;
          frmLogin.Hide;
        end
        else if tblLogin['Role'] = 'coach' then
        begin
          ShowMessage('Login Successful');
          frmCoach.Show;
          frmLogin.Hide;
        end;
      end;
      tblLogin.Next;
      { with frmData do
        begin
        tblLogin.Locate('Username', sUN, []);
        begin
        if tblLogin['Username'] = sUN then
        begin
        b := true;
        end;
        end;
        tblLogin.Locate('Password', sP, []);
        begin
        if tblLogin['Password'] = sP then
        begin
        s := true;
        end;

        end;
        end; }

      // go to next form
      { if s AND b then
        begin
        with frmData do
        begin
        blLogin['Role'] = 'admin' then
        begin
        ShowMessage('Login Successful');
        frmAdmin.Show;
        frmLogin.Hide;
        end
        else if tblLogin['Role'] = 'Client' then
        begin
        ShowMessage('Login Successful');
        frmClient.Show;
        frmLogin.Hide;
        end
        else if tblLogin['Role'] = 'coach' then
        begin
        ShowMessage('Login Successful');
        frmCoach.Show;
        frmLogin.Hide;
        end;




        end;
        end
        else
        begin
        ShowMessage('Username or password Incorrect'); }
    end;

    // check for blanks
    if edtUNL.Text = '' then
    begin
      ShowMessage('Username Not Entered');
    end
    else if edtPL.Text = '' then
    begin
      ShowMessage('Password Not Entered');
    end;

  end;
end;

procedure TfrmLogin.FormCreate(Sender: TObject);
begin
  // frmData.tblLogin.Open;
  // frmData.tblLogin.Active
end;

procedure TfrmLogin.lblForgotClick(Sender: TObject);
begin
  frmSignup.Show;
  frmLogin.Hide;
end;

end.
