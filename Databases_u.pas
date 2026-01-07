unit Databases_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.DBGrids;

type
  TfrmData = class(TForm)
    ADOConnection1: TADOConnection;
    DataSource1: TDataSource;
    tblLogin: TADOTable;
    WCconnect: TADOConnection;
    WCTable: TADOTable;
    WCData: TDataSource;
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmData: TfrmData;

implementation


{$R *.dfm}

procedure TfrmData.FormCreate(Sender: TObject);
begin
//ADOConnection1.LoginPrompt := False;

end;

end.
