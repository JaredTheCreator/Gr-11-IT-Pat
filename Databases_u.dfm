object frmData: TfrmData
  Left = 0
  Top = 0
  Caption = 'Databases'
  ClientHeight = 319
  ClientWidth = 459
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  OnCreate = FormCreate
  TextHeight = 15
  object ADOConnection1: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\jared\OneD' +
      'rive\Documents\Delpi\gr11\PAT\Pat v11\Jared Veldtsman\FIT4LIVING' +
      '\Win32\Debug\Databases\dbLogin.mdb;Mode=ReadWrite;Persist Securi' +
      'ty Info=False;Jet OLEDB:System database="";Jet OLEDB:Registry Pa' +
      'th="";Jet OLEDB:Database Password="";Jet OLEDB:Engine Type=5;Jet' +
      ' OLEDB:Database Locking Mode=0;Jet OLEDB:Global Partial Bulk Ops' +
      '=2;Jet OLEDB:Global Bulk Transactions=1;Jet OLEDB:New Database P' +
      'assword="";Jet OLEDB:Create System Database=False;Jet OLEDB:Encr' +
      'ypt Database=False;Jet OLEDB:Don'#39't Copy Locale on Compact=False;' +
      'Jet OLEDB:Compact Without Replica Repair=False;Jet OLEDB:SFP=Fal' +
      'se'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 104
    Top = 72
  end
  object DataSource1: TDataSource
    DataSet = tblLogin
    Left = 296
    Top = 72
  end
  object tblLogin: TADOTable
    Active = True
    Connection = ADOConnection1
    CursorType = ctStatic
    TableName = 'tblLogin'
    Left = 208
    Top = 72
  end
  object WCconnect: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\jared\OneD' +
      'rive\Documents\Delpi\gr11\PAT\Pat v11\Jared Veldtsman\FIT4LIVING' +
      '\Win32\Debug\Databases\dbLibrary.mdb;Mode=ReadWrite;Persist Secu' +
      'rity Info=False'
    LoginPrompt = False
    Mode = cmReadWrite
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 96
    Top = 24
  end
  object WCTable: TADOTable
    Connection = WCconnect
    TableName = 'tblPersonal'
    Left = 200
    Top = 24
  end
  object WCData: TDataSource
    DataSet = WCTable
    Left = 296
    Top = 32
  end
end
