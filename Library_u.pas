unit Library_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.Grids, Vcl.DBGrids,
  Vcl.StdCtrls, Data.Win.ADODB, Client_u ;

type
  TfrmLibrary = class(TForm)
    DBGrid1: TDBGrid;
    btnBack: TButton;
    btnClose: TButton;
    libConnect: TADOConnection;
    libTable: TADOTable;
    libData: TDataSource;
    procedure btnBackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmLibrary: TfrmLibrary;

implementation

{$R *.dfm}

procedure TfrmLibrary.btnBackClick(Sender: TObject);
begin
self.Hide;
frmClient.show;
end;

end.
