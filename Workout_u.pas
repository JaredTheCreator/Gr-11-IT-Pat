unit Workout_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Client_u, Vcl.Skia,
  Vcl.ExtCtrls, Data.DB, Data.Win.ADODB;

type
  TfrmWorkout = class(TForm)
    lblStart: TLabel;
    redOutput: TMemo;
    lblChoose: TLabel;
    btnPersonal: TButton;
    btnLibrary: TButton;
    btnDownload: TButton;
    btnBack: TButton;
    btnClose: TButton;
    imgBack: TImage;
    ADOTable1: TADOTable;
    DataSource1: TDataSource;
    ADOTable2: TADOTable;
    DataSource2: TDataSource;
    procedure btnCloseClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
    procedure btnPersonalClick(Sender: TObject);
    procedure btnLibraryClick(Sender: TObject);
    procedure btnDownloadClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWorkout: TfrmWorkout;

implementation

uses Personal_u, Library_u;

{$R *.dfm}

procedure TfrmWorkout.btnBackClick(Sender: TObject);
begin
  frmWorkout.Hide;
  frmClient.Show;
end;

procedure TfrmWorkout.btnCloseClick(Sender: TObject);
begin
  Application.Terminate;
end;

procedure TfrmWorkout.btnDownloadClick(Sender: TObject);
var
  tDownload: TextFile; // Declare a variable of type TTextFile
  FileName: string;

begin

  // Specify the file name where the content will be saved
  FileName := 'Download.txt';

  // Assign the file to the text file variable
  AssignFile(tDownload, FileName);

  // Create or overwrite the file
  Rewrite(tDownload);

  // Write the content of the memo to the text file
  WriteLn(tDownload, redOutput.Lines.Text);

  // Close the file after writing
  CloseFile(tDownload);

end;

procedure TfrmWorkout.btnLibraryClick(Sender: TObject);
begin
  // Locate the first record in tblLibrary and check if it exists
  if frmLibrary.libTable.Locate('Workout', '', []) then
  begin
    // Fetch the workout details from tblLibrary
    redOutput.Lines.Add('Library Workout:');
    redOutput.Lines.Add('====================================');
    redOutput.Lines.Add('Workout: ' + frmLibrary.libTable['Workout']);
    redOutput.Lines.Add('Day Plan: ' + frmLibrary.libTable['DayPlan']);
    redOutput.Lines.Add('====================================');
  end
  else
  begin
    // If no records, notify the user
    ShowMessage('No library workouts found in the database.');
  end;
end;

procedure TfrmWorkout.btnPersonalClick(Sender: TObject);
begin

  with frmPersonal do
  begin
    if frmPersonal.Ptable.Locate('Workout', '', []) then
    begin
      // Fetch the workout details from tblPersonal
      redOutput.Lines.Add('Personal Workout:');
      redOutput.Lines.Add('====================================');
      redOutput.Lines.Add('Workout: ' + frmPersonal.Ptable['Workout']);
      redOutput.Lines.Add('Day Plan: ' + frmPersonal.Ptable['DayPlan']);
      redOutput.Lines.Add('====================================');
    end
    else
    begin
      // If no records, notify the user
      ShowMessage('No personal workouts found in the database.');
    end;
  end;
end;

end.
