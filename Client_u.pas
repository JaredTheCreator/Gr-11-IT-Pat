unit Client_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Data.DB,Login_u,
  Vcl.Grids, Vcl.DBGrids, Vcl.Imaging.jpeg;

type
  TfrmClient = class(TForm)
    pnlWC1: TPanel;
    lblWO: TLabel;
    btnBack5: TButton;
    btnClose5: TButton;
    lblDownload: TLabel;
    lblArms: TLabel;
    lblBack: TLabel;
    lblAbs: TLabel;
    lblLegs: TLabel;
    imgClient: TImage;
    lblWOPage: TLabel;
    lblWOLibrary: TLabel;
    lblWOCreate: TLabel;
    imgL: TImage;
    btnCreate: TButton;
    imgWO: TImage;
    lblRQ: TLabel;
    btnR: TButton;
    lblFeedback: TLabel;
    btnRQ2: TButton;
    procedure btnClose5Click(Sender: TObject);
    procedure btnBack5Click(Sender: TObject);
    procedure btnDownloadClick(Sender: TObject);
    procedure imgWOClick(Sender: TObject);
    procedure imgLClick(Sender: TObject);
    procedure btnRClick(Sender: TObject);
    procedure btnCreateClick(Sender: TObject);
    procedure btnRQ2Click(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
     var
     sName : string;
      sRole : string;

  end;

var
  frmClient: TfrmClient;


implementation

uses

Workout_u, Create_u, Library_u, Admin_u, Databases_u;

{$R *.dfm}

procedure TfrmClient.btnBack5Click(Sender: TObject);
begin
//Goes to next form
self.Hide;
frmLogin.Show;
end;

procedure TfrmClient.btnClose5Click(Sender: TObject);
begin
//closes app
Application.Terminate;
end;

procedure TfrmClient.btnCreateClick(Sender: TObject);
begin
//Goes to next form
 frmClient.Hide;
 frmWOCreate.Show;
end;

procedure TfrmClient.btnDownloadClick(Sender: TObject);
var
tDownload : textfile;
sLine, SelectedWorkout : string;

begin
//Downloads the workout to a textfile


end;

procedure TfrmClient.btnRClick(Sender: TObject);


begin
 //Declairs variable
ShowMessage('The Roles to Request are: Admin, Client and Coach');
sRole := InputBox('Role','Enter A Role you Would Like to request:','');
sName := frmLogin.edtUNL.Text ;

//Validation check
if sRole = '' then
 begin
  ShowMessage('You Did Not Enter A Role')
 end
 else
 begin
 //Output The role request
  frmAdmin.memAdmin.Lines.Add('Role Change Request');
  frmAdmin.memAdmin.Lines.Add('==================================');
  frmAdmin.memAdmin.Lines.Add( sName + ' Has Requested a Role Change To: ' + sRole  );
  frmAdmin.memAdmin.Lines.Add('') ;
  frmAdmin.memAdmin.Lines.Add('==================================');
  ShowMessage('Request Sent')  ;
 end;

end;

procedure TfrmClient.btnRQ2Click(Sender: TObject);
var
sFeedback : string;

begin
sFeedback := InputBox('Feedback','What Improvements can be made:','');
sName := frmLogin.edtUNL.Text ;

if sFeedback = '' then
 begin
  ShowMessage('You Did Not Enter Any Feedback')
 end
 else
 begin
 //Output Feedback RQ
  frmAdmin.memAdmin.Lines.Add('Client Feedback/Improvements that can be made');
  frmAdmin.memAdmin.Lines.Add('==================================');
  frmAdmin.memAdmin.Lines.Add( sName + ' Has Requested to improve: ' + sFeedback  )  ;
  frmAdmin.memAdmin.Lines.Add('') ;
  frmAdmin.memAdmin.Lines.Add('==================================');
  ShowMessage('Feedback Sent')  ;
 end;


end;

procedure TfrmClient.imgLClick(Sender: TObject);
begin
//Goes to next form
self.Hide;
frmLibrary.show;
end;

procedure TfrmClient.imgWOClick(Sender: TObject);
begin
//Goes to next form
frmClient.Hide;
frmWorkout.show;
end;

end.
