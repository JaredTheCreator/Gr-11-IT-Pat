unit Personal_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.Grids,
  Vcl.StdCtrls, Vcl.DBGrids, Client_u ;


type
  TfrmPersonal = class(TForm)
    DBPersonal: TDBGrid;
    btnBack: TButton;
    btnClose: TButton;
    PConnect: TADOConnection;
    Ptable: TADOTable;
    Pdata: TDataSource;
    procedure btnCloseClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPersonal: TfrmPersonal;

implementation

{$R *.dfm}

procedure TfrmPersonal.btnBackClick(Sender: TObject);
begin
self.Hide;
frmClient.show;
end;

procedure TfrmPersonal.btnCloseClick(Sender: TObject);
begin
Application.Terminate;
end;

end.
