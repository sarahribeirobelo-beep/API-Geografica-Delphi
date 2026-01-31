object Form1: TForm1
  Left = 0
  Top = 0
  Caption = 'Form1'
  ClientHeight = 441
  ClientWidth = 624
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -12
  Font.Name = 'Segoe UI'
  Font.Style = []
  TextHeight = 15
  object grpInformacoes: TGroupBox
    Left = 0
    Top = 184
    Width = 553
    Height = 249
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI Semibold'
    Font.Style = []
    ParentBackground = False
    ParentColor = False
    ParentFont = False
    TabOrder = 8
    object lblNome: TLabel
      Left = 35
      Top = 40
      Width = 88
      Height = 19
      Caption = 'Nome Oficial'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblCapital: TLabel
      Left = 35
      Top = 83
      Width = 47
      Height = 19
      Caption = 'Capital'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblMoeda: TLabel
      Left = 35
      Top = 213
      Width = 47
      Height = 19
      Caption = 'Moeda'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblPopulacao: TLabel
      Left = 35
      Top = 167
      Width = 71
      Height = 19
      Caption = 'Popula'#231#227'o'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
    object lblRegiao: TLabel
      Left = 35
      Top = 129
      Width = 47
      Height = 19
      Caption = 'Regi'#227'o'
      Font.Charset = ANSI_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI'
      Font.Style = [fsBold]
      ParentFont = False
    end
  end
  object pnlBusca: TPanel
    Left = 0
    Top = 0
    Width = 624
    Height = 178
    Align = alTop
    BevelKind = bkSoft
    BevelOuter = bvNone
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 15790320
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 7
    object lblPais: TLabel
      Left = 33
      Top = 88
      Width = 105
      Height = 19
      Caption = 'Pa'#237's de Pesquisa:'
      Font.Charset = DEFAULT_CHARSET
      Font.Color = clWindowText
      Font.Height = -14
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentFont = False
      StyleName = 'Windows'
    end
  end
  object btnConsultar: TButton
    Left = 376
    Top = 112
    Width = 129
    Height = 30
    Caption = 'Consultar'
    Default = True
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 12937777
    Font.Height = -12
    Font.Name = 'Segoe UI Semibold'
    Font.Style = []
    ParentFont = False
    TabOrder = 1
    OnClick = btnConsultarClick
  end
  object edtMoeda: TEdit
    Left = 176
    Top = 397
    Width = 300
    Height = 23
    TabStop = False
    Color = clBtnFace
    ReadOnly = True
    TabOrder = 6
  end
  object edtPopulacao: TEdit
    Left = 176
    Top = 351
    Width = 300
    Height = 23
    TabStop = False
    Color = clBtnFace
    ReadOnly = True
    TabOrder = 5
  end
  object edtRegiao: TEdit
    Left = 176
    Top = 313
    Width = 300
    Height = 23
    TabStop = False
    Color = clBtnFace
    ReadOnly = True
    TabOrder = 4
  end
  object edtCapital: TEdit
    Left = 176
    Top = 267
    Width = 300
    Height = 23
    TabStop = False
    Color = clBtnFace
    ReadOnly = True
    TabOrder = 3
  end
  object edtPais: TEdit
    Left = 35
    Top = 115
    Width = 300
    Height = 23
    Font.Charset = DEFAULT_CHARSET
    Font.Color = clWindowText
    Font.Height = -12
    Font.Name = 'Segoe UI Semibold'
    Font.Style = []
    ParentFont = False
    TabOrder = 0
  end
  object edtNomeOficial: TEdit
    Left = 176
    Top = 224
    Width = 300
    Height = 23
    TabStop = False
    Color = clBtnFace
    ReadOnly = True
    TabOrder = 2
  end
  object pnlTitulo: TPanel
    Left = 80
    Top = 21
    Width = 401
    Height = 44
    BevelKind = bkSoft
    BevelOuter = bvNone
    Color = clWhite
    Font.Charset = DEFAULT_CHARSET
    Font.Color = 15790320
    Font.Height = -12
    Font.Name = 'Segoe UI'
    Font.Style = []
    ParentBackground = False
    ParentFont = False
    TabOrder = 9
    object lblTitulo: TLabel
      Left = 44
      Top = -2
      Width = 292
      Height = 37
      Alignment = taCenter
      Caption = 'GeoConsulta - API REST'
      Color = clCoral
      Font.Charset = ANSI_CHARSET
      Font.Color = 11033647
      Font.Height = -27
      Font.Name = 'Segoe UI Semibold'
      Font.Style = [fsBold]
      ParentColor = False
      ParentFont = False
    end
  end
  object NetHTTPClient1: TNetHTTPClient
    UserAgent = 'Embarcadero URI Client/1.0'
    Left = 512
    Top = 400
  end
end
