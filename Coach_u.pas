unit Coach_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, Vcl.Mask, Login_u,
  Vcl.DBCtrls, Vcl.Imaging.jpeg, Data.DB, Vcl.Grids, Vcl.DBGrids, Data.Win.ADODB;

type
  TfrmCoach = class(TForm)
    pnlWC2: TPanel;
    btnClose4: TButton;
    btnBack2: TButton;
    btnAddWorkout: TButton;
    lblAdd: TLabel;
    edtNewWorkout: TEdit;
    btnDeleteWorkout: TButton;
    imaCoach: TImage;
    lblRC: TLabel;
    btnRQ: TButton;
    DBGrid1: TDBGrid;
    lblLibrary: TLabel;
    libConnect: TADOConnection;
    libData: TDataSource;
    libTable: TADOTable;
    procedure btnClose4Click(Sender: TObject);
    procedure btnBack2Click(Sender: TObject);
    procedure btnDeleteWorkoutClick(Sender: TObject);
    procedure btnAddWorkoutClick(Sender: TObject);
    procedure btnRQClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCoach: TfrmCoach;

implementation

uses Client_u, Admin_u;

{$R *.dfm}

procedure TfrmCoach.btnAddWorkoutClick(Sender: TObject);
var
 NewWorkout: string;

begin
// Check if edtNewWorkout is not empty
  if edtNewWorkout.Text = '' then
  begin
    ShowMessage('Please enter a workout name.');
    Exit;
  end;

// Start adding a new record to the Library table

end;

procedure TfrmCoach.btnBack2Click(Sender: TObject);
begin
// goes to next form
self.Hide;
frmLogin.show;
end;

procedure TfrmCoach.btnClose4Click(Sender: TObject);
begin
//closes app
Application.Terminate;
end;

procedure TfrmCoach.btnDeleteWorkoutClick(Sender: TObject);
var
 SelectedWorkoutIndex: Integer;

begin
// Check if edtNewWorkout is not empty
 if edtNewWorkout.Text = '' then
  begin
    ShowMessage('Please enter a workout name.');
    Exit;
  end;




end;

procedure TfrmCoach.btnRQClick(Sender: TObject);
var
sRole, sName : String;

begin
//Gives roles opts then retrieves answer and converts to a string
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
  frmAdmin.memAdmin.Lines.Add('Role Change Request');
  frmAdmin.memAdmin.Lines.Add('==================================');
  frmAdmin.memAdmin.Lines.Add( sName + ' Has Requested a Role Change To: ' + sRole + #11 )  ;
  frmAdmin.memAdmin.Lines.Add('==================================');
  ShowMessage('Request Sent')  ;
 end;

end;

end.

