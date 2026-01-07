unit Admin_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Login_u,
  Vcl.Imaging.jpeg, Data.DB, Vcl.Grids, Vcl.DBGrids;

type
  TfrmAdmin = class(TForm)
    pnlWC: TPanel;
    lblManage: TLabel;
    imgAdmin: TImage;
    btnClose3: TButton;
    btnBack: TButton;
    edtData: TEdit;
    btnAdd: TButton;
    btnRemove: TButton;
    DBGrid1: TDBGrid;
    lblEnter: TLabel;
    lblAR: TLabel;
    lblRC: TLabel;
    btnCR: TButton;
    memAdmin: TMemo;
    lblInfo: TLabel;
    lblLogin: TLabel;
    btnLogin: TButton;
    btnClear: TButton;
    procedure btnClose3Click(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure btnAddClick(Sender: TObject);
    procedure btnRemoveClick(Sender: TObject);
    procedure btnLoginClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure btnCRClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAdmin: TfrmAdmin;

implementation

uses databases_u, Client_u;

{$R *.dfm}

procedure TfrmAdmin.btnAddClick(Sender: TObject);
var
sAdd, sUN, sRole : String;
iPassword : Integer;

begin
//Add users

sUN := InputBox('Add UserName','Enter A Username:', '');
sRole := InputBox('Add Role','Enter A Role:', '');
iPassword := StrToInt( InputBox('Add Password','Enter A Password:', ''));


if sUN = '' then
 begin
   showmessage('You have Not entered A Username');
 end
 else
if sRole = '' then
 begin
   showmessage('You have Not entered A Role');
 end
 else
if iPassword = 0 then
 begin
  showmessage('You have Not entered A Password')
 end
 else
 begin

  with frmdata do
  begin
   tblLogin.Insert;
   tblLogin['Username'] := sUN;
   tblLogin['Role'] := sRole;
   tblLogin['Password'] := iPassword;
   tbllogin.Post;
  end;

 end;




end;

procedure TfrmAdmin.btnBackClick(Sender: TObject);
begin
// Goes to the next form
self.Hide;
frmLogin.show;
end;

procedure TfrmAdmin.btnClearClick(Sender: TObject);
begin
//Clears the memo box

memAdmin.Clear;
end;

procedure TfrmAdmin.btnClose3Click(Sender: TObject);
begin
//Close app
Application.Terminate;
end;

procedure TfrmAdmin.btnCRClick(Sender: TObject);
var
sRole : String;

begin
// Locate the user in the database based on the username

sRole := frmClient.sRole;

with frmData do
 begin
  if tbllogin.Locate('Username', frmClient.sName, []) then
   begin
    tblLogin.Edit;// Enable editing of the located record

    // Enable editing of the located record   and Checks for the role

   if frmClient.sRole = 'Client' then
    begin
     tblLogin['Role'] := 'Client';
    end
    else
   if frmClient.sRole = 'Coach' then
    begin
     tblLogin['Role'] := 'Coach';
    end
   else
   if frmClient.sRole = 'Admin' then
    begin
     tblLogin['Role'] := 'Admin';
    end;

    tblLogin.Post;  // Save changes to the database

   end;
 end;

end;

procedure TfrmAdmin.btnLoginClick(Sender: TObject);
begin
// Logins to next form
self.Hide;
frmClient.Show;
end;

procedure TfrmAdmin.btnRemoveClick(Sender: TObject);
var
sRemove : String;

begin

// Removes User
if edtData.Text = '' then
 begin
   showmessage('You have entered in Nothing');
 end;


sRemove := edtData.Text;

with frmData do
 begin
  if tblLogin.Locate('LoginID',sRemove,[]) = true then
   begin
     tblLogin.Delete;
   end
   else
   begin
     showmessage('Record Not Found');
   end;

 end;

end;

end.
