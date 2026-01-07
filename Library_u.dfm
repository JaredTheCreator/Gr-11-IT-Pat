object frmLibrary: TfrmLibrary
  Left = 0
  Top = 0
  Caption = 'Library'
  ClientHeight = 320
  ClientWidth = 533
  Color = clCream
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  Position = poDesktopCenter
  TextHeight = 15
  object DBGrid1: TDBGrid
    Left = 40
    Top = 24
    Width = 433
    Height = 225
    DataSource = libData
    TabOrder = 0
    TitleFont.Charset = DEFAULT_CHARSET
    TitleFont.Color = clWindowText
    TitleFont.Height = -12
    TitleFont.Name = 'Segoe UI'
    TitleFont.Style = []
    Columns = <
      item
        Expanded = False
        FieldName = 'LibraryID'
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Type'
        Width = 70
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Difficulty'
        Width = 150
        Visible = True
      end
      item
        Expanded = False
        FieldName = 'Plan'
        Width = 130
        Visible = True
      end>
  end
  object btnBack: TButton
    Left = 0
    Top = 270
    Width = 75
    Height = 25
    Caption = 'Back'
    TabOrder = 1
    OnClick = btnBackClick
  end
  object btnClose: TButton
    Left = 450
    Top = 270
    Width = 75
    Height = 25
    Caption = 'Close'
    TabOrder = 2
  end
  object libConnect: TADOConnection
    Connected = True
    ConnectionString = 
      'Provider=Microsoft.Jet.OLEDB.4.0;Data Source=C:\Users\jared\OneD' +
      'rive\Documents\Delpi\gr11\PAT\Pat v11\Jared Veldtsman\FIT4LIVING' +
      '\Win32\Debug\Databases\dbLibrary.mdb;Mode=Read;Persist Security ' +
      'Info=False'
    LoginPrompt = False
    Mode = cmRead
    Provider = 'Microsoft.Jet.OLEDB.4.0'
    Left = 160
    Top = 264
  end
  object libTable: TADOTable
    Active = True
    Connection = libConnect
    CursorType = ctStatic
    TableName = 'tblLibrary'
    Left = 248
    Top = 264
  end
  object libData: TDataSource
    DataSet = libTable
    Left = 352
    Top = 264
  end
end
