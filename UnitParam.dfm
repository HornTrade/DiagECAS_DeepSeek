object FormConfigur: TFormConfigur
  Left = 1124
  Top = 148
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1055#1072#1088#1072#1084#1077#1090#1088#1080#1088#1086#1074#1072#1085#1080#1077
  ClientHeight = 563
  ClientWidth = 683
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poScreenCenter
  OnClose = FormClose
  OnCreate = FormCreate
  OnKeyDown = FormKeyDown
  OnKeyUp = FormKeyUp
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object StatusBar: TStatusBar
    Left = 0
    Top = 544
    Width = 683
    Height = 19
    Panels = <>
    SimplePanel = True
  end
  object PageControl: TPageControl
    Left = 0
    Top = 0
    Width = 683
    Height = 494
    ActivePage = TabSheet1
    Align = alTop
    TabOrder = 1
    object TabSheet1: TTabSheet
      Caption = #1053#1072#1089#1090#1088#1086#1081#1082#1072' '#1091#1088#1086#1074#1085#1077#1081
      object Label3: TLabel
        Left = 96
        Top = 365
        Width = 86
        Height = 13
        Caption = #1042#1077#1088#1093#1085#1080#1081' '#1091#1088#1086#1074#1077#1085#1100
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label5: TLabel
        Left = 256
        Top = 365
        Width = 116
        Height = 13
        Caption = #1053#1086#1088#1084#1072#1083#1100#1085#1099#1081' '#1091#1088#1086#1074#1077#1085#1100' I'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label4: TLabel
        Left = 424
        Top = 365
        Width = 84
        Height = 13
        Caption = #1053#1080#1078#1085#1080#1081' '#1091#1088#1086#1074#1077#1085#1100
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label7: TLabel
        Left = 11
        Top = 65
        Width = 36
        Height = 16
        Caption = 'PgUP'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label8: TLabel
        Left = 6
        Top = 265
        Width = 51
        Height = 16
        Caption = 'PgDown'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clWindowText
        Font.Height = -13
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
      end
      object Label6: TLabel
        Left = 96
        Top = 421
        Width = 86
        Height = 13
        Caption = #1042#1077#1088#1093#1085#1080#1081' '#1091#1088#1086#1074#1077#1085#1100
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label9: TLabel
        Left = 256
        Top = 421
        Width = 116
        Height = 13
        Caption = #1053#1086#1088#1084#1072#1083#1100#1085#1099#1081' '#1091#1088#1086#1074#1077#1085#1100' I'
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object Label10: TLabel
        Left = 424
        Top = 421
        Width = 84
        Height = 13
        Caption = #1053#1080#1078#1085#1080#1081' '#1091#1088#1086#1074#1077#1085#1100
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        Visible = False
      end
      object btnLeft: TSpeedButton
        Left = 8
        Top = 384
        Width = 71
        Height = 22
        AllowAllUp = True
        GroupIndex = 1
        Caption = #1044#1055' '#1083#1077#1074#1099#1081
        Visible = False
        OnClick = btnLeftClick
      end
      object btnRight: TSpeedButton
        Left = 8
        Top = 440
        Width = 71
        Height = 22
        AllowAllUp = True
        GroupIndex = 2
        Caption = #1044#1055' '#1087#1088#1072#1074#1099#1081
        Visible = False
        OnClick = btnRightClick
      end
      object btnInvertSens1: TSpeedButton
        Left = 578
        Top = 376
        Width = 84
        Height = 35
        AllowAllUp = True
        GroupIndex = 3
        OnClick = btnInvertSens1Click
      end
      object btnInvertSens2: TSpeedButton
        Left = 578
        Top = 430
        Width = 84
        Height = 35
        AllowAllUp = True
        GroupIndex = 4
        OnClick = btnInvertSens2Click
      end
      object btnUp: TBitBtn
        Left = 9
        Top = 91
        Width = 41
        Height = 57
        TabOrder = 0
        OnKeyDown = btnUpKeyDown
        OnKeyUp = btnUpKeyUp
        OnMouseDown = btnUpMouseDown
        OnMouseUp = btnUpMouseUp
        Glyph.Data = {
          76020000424D7602000000000000760000002800000020000000200000000100
          0400000000000002000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
          0000000000000000000000000000000000000000000000000000000000000008
          8888888888000000000000000000008888888888888000000000000000000088
          777777777880000000000000000000887AAAAAAA788000000000000000000088
          7AAAAAAA7880000000000000000000887AAAAAAA788000000000000000000088
          7AAAAAAA7880000000000000000000887AAAAAAA788000000000000000000088
          7AAAAAAA7880000000000000000000887AAAAAAA788000000000000000000088
          7AAAAAAA7880000000000000000000887AAAAAAA788000000000000000000088
          7AAAAAAA7880000000000000000000887AAAAAAA788000000000000088888888
          7AAAAAAA7888888880000000088888887AAAAAAA788888880000000000887777
          7AAAAAAA77777880000000000008877AAAAAAAAAAA7788000000000000008877
          AAAAAAAAA778800000000000000008877AAAAAAA778800000000000000000088
          77AAAAA7788000000000000000000008877AAA77880000000000000000000000
          8877A77880000000000000000000000008877788000000000000000000000000
          0088788000000000000000000000000000088800000000000000000000000000
          0000800000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      object btnDown: TBitBtn
        Left = 9
        Top = 200
        Width = 41
        Height = 57
        TabOrder = 1
        OnKeyDown = btnDownKeyDown
        OnKeyUp = btnDownKeyUp
        OnMouseDown = btnDownMouseDown
        OnMouseUp = btnDownMouseUp
        Glyph.Data = {
          76020000424D7602000000000000760000002800000020000000200000000100
          0400000000000002000000000000000000001000000000000000000000000000
          80000080000000808000800000008000800080800000C0C0C000808080000000
          FF0000FF000000FFFF00FF000000FF00FF00FFFF0000FFFFFF00000000000000
          0000000000000000000000000000000000000000000000000000000000000000
          0000000000000000000000000000000000080000000000000000000000000000
          0088800000000000000000000000000008878800000000000000000000000000
          88777880000000000000000000000008877A7788000000000000000000000088
          77AAA7788000000000000000000008877AAAAA77880000000000000000008877
          AAAAAAA778800000000000000008877AAAAAAAAA7788000000000000008877AA
          AAAAAAAAA77880000000000008877777AAAAAAA7777788000000000088888887
          AAAAAAA7888888800000000888888887AAAAAAA7888888880000000000000887
          AAAAAAA7880000000000000000000887AAAAAAA7880000000000000000000887
          AAAAAAA7880000000000000000000887AAAAAAA7880000000000000000000887
          AAAAAAA7880000000000000000000887AAAAAAA7880000000000000000000887
          AAAAAAA7880000000000000000000887AAAAAAA7880000000000000000000887
          AAAAAAA7880000000000000000000887AAAAAAA7880000000000000000000887
          AAAAAAA788000000000000000000088777777777880000000000000000000888
          8888888888000000000000000000008888888888800000000000000000000000
          0000000000000000000000000000000000000000000000000000}
      end
      object eUpperLevel1: TEdit
        Left = 96
        Top = 383
        Width = 44
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 2
        Text = '0'
      end
      object eNormLevel1: TEdit
        Left = 256
        Top = 383
        Width = 44
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 3
        Text = '0'
      end
      object eLowerLevel1: TEdit
        Left = 424
        Top = 383
        Width = 44
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clBlue
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 4
        Text = '0'
      end
      object btnFixUp1: TBitBtn
        Left = 144
        Top = 381
        Width = 89
        Height = 25
        Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100
        TabOrder = 5
        OnClick = btnFixUp1Click
      end
      object btnFixNorm1: TBitBtn
        Left = 304
        Top = 381
        Width = 89
        Height = 25
        Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100
        TabOrder = 6
        OnClick = btnFixNorm1Click
      end
      object btnFixLow1: TBitBtn
        Left = 472
        Top = 381
        Width = 89
        Height = 25
        Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100
        TabOrder = 7
        OnClick = btnFixLow1Click
      end
      object ChartLevel: TChart
        Left = 72
        Top = 3
        Width = 585
        Height = 358
        AllowPanning = pmHorizontal
        BackWall.Brush.Color = clWhite
        BackWall.Color = clWhite
        BottomWall.Brush.Color = clWhite
        MarginBottom = 2
        MarginLeft = 0
        MarginRight = 2
        MarginTop = 2
        Title.Text.Strings = (
          'TChart')
        Title.Visible = False
        BackColor = clWhite
        BottomAxis.Automatic = False
        BottomAxis.AutomaticMaximum = False
        BottomAxis.AutomaticMinimum = False
        BottomAxis.Maximum = 20.000000000000000000
        BottomAxis.MinorGrid.Style = psDash
        LeftAxis.Automatic = False
        LeftAxis.AutomaticMaximum = False
        LeftAxis.AutomaticMinimum = False
        LeftAxis.ExactDateTime = False
        LeftAxis.Increment = 50.000000000000000000
        LeftAxis.LabelsMultiLine = True
        LeftAxis.Maximum = 260.000000000000000000
        LeftAxis.MinorGrid.Color = clSilver
        LeftAxis.MinorGrid.Style = psDashDotDot
        LeftAxis.MinorGrid.SmallDots = True
        LeftAxis.MinorGrid.Visible = True
        LeftAxis.MinorTicks.Style = psDash
        Legend.ColorWidth = 10
        Legend.ShadowSize = 1
        Legend.TopPos = 4
        Legend.Visible = False
        RightAxis.Visible = False
        TopAxis.Visible = False
        View3D = False
        TabOrder = 8
        object Series1: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = clBlue
          LinePen.Color = clBlue
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
        object Series2: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = clLime
          LinePen.Color = clLime
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
      end
      object eUpperLevel2: TEdit
        Left = 96
        Top = 439
        Width = 44
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 9
        Text = '0'
        Visible = False
      end
      object btnFixUp2: TBitBtn
        Left = 144
        Top = 437
        Width = 89
        Height = 25
        Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100
        TabOrder = 10
        Visible = False
        OnClick = btnFixUp2Click
      end
      object eNormLevel2: TEdit
        Left = 256
        Top = 439
        Width = 44
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 11
        Text = '0'
        Visible = False
      end
      object btnFixNorm2: TBitBtn
        Left = 304
        Top = 437
        Width = 89
        Height = 25
        Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100
        TabOrder = 12
        Visible = False
        OnClick = btnFixNorm2Click
      end
      object eLowerLevel2: TEdit
        Left = 424
        Top = 439
        Width = 44
        Height = 21
        Font.Charset = DEFAULT_CHARSET
        Font.Color = clGreen
        Font.Height = -11
        Font.Name = 'MS Sans Serif'
        Font.Style = []
        ParentFont = False
        TabOrder = 13
        Text = '0'
        Visible = False
      end
      object btnFixLow2: TBitBtn
        Left = 472
        Top = 437
        Width = 89
        Height = 25
        Caption = #1047#1072#1092#1080#1082#1089#1080#1088#1086#1074#1072#1090#1100
        TabOrder = 14
        Visible = False
        OnClick = btnFixLow2Click
      end
    end
    object TabSheet2: TTabSheet
      Caption = #1055#1072#1088#1072#1084#1077#1090#1088#1099
      ImageIndex = 1
      object GroupBox2: TGroupBox
        Left = 0
        Top = 3
        Width = 433
        Height = 134
        Caption = #1050#1086#1085#1092#1080#1075#1091#1088#1072#1094#1080#1103
        TabOrder = 0
        object GroupBox3: TGroupBox
          Left = 8
          Top = 24
          Width = 129
          Height = 97
          Caption = #1044#1072#1090#1095#1080#1082#1080' '#1076#1072#1074#1083#1077#1085#1080#1103
          TabOrder = 0
          object Label1: TLabel
            Left = 8
            Top = 24
            Width = 59
            Height = 13
            Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
          end
          object cntSensP: TEdit
            Left = 8
            Top = 40
            Width = 113
            Height = 21
            TabOrder = 0
            Text = '0'
            OnKeyPress = cntSensPKeyPress
          end
        end
        object GroupBox4: TGroupBox
          Left = 144
          Top = 24
          Width = 129
          Height = 97
          Caption = #1044#1072#1090#1095#1080#1082#1080' '#1087#1086#1083#1086#1078#1077#1085#1080#1103
          TabOrder = 1
          object Label2: TLabel
            Left = 8
            Top = 24
            Width = 59
            Height = 13
            Caption = #1050#1086#1083#1080#1095#1077#1089#1090#1074#1086
          end
          object cntSensH: TEdit
            Left = 8
            Top = 40
            Width = 113
            Height = 21
            MaxLength = 1
            TabOrder = 0
            Text = '1'
            OnKeyPress = cntSensHKeyPress
          end
        end
        object GroupBox5: TGroupBox
          Left = 280
          Top = 24
          Width = 145
          Height = 97
          Caption = #1057#1082#1086#1088#1086#1089#1090#1100
          TabOrder = 2
          object cbCan: TCheckBox
            Left = 8
            Top = 48
            Width = 121
            Height = 17
            Caption = 'CAN'
            Checked = True
            State = cbChecked
            TabOrder = 0
          end
          object cbTaho: TCheckBox
            Left = 8
            Top = 24
            Width = 129
            Height = 17
            Caption = #1058#1072#1093#1086#1075#1088#1072#1092' ('#1087#1088#1080#1086#1088#1080#1090#1077#1090')'
            Checked = True
            State = cbChecked
            TabOrder = 1
          end
        end
      end
      object StrGrid1: TStringGrid
        Left = 1
        Top = 141
        Width = 672
        Height = 325
        ColCount = 4
        DefaultRowHeight = 18
        FixedCols = 0
        RowCount = 19
        ScrollBars = ssVertical
        TabOrder = 1
        OnSelectCell = StrGrid1SelectCell
        ColWidths = (
          36
          506
          54
          54)
      end
      object btnSaveInFile: TBitBtn
        Left = 552
        Top = 72
        Width = 97
        Height = 25
        Caption = #1042' '#1092#1072#1081#1083
        TabOrder = 2
        OnClick = btnSaveInFileClick
      end
      object btnLoadFromFile: TBitBtn
        Left = 552
        Top = 104
        Width = 97
        Height = 25
        Caption = #1048#1079' '#1092#1072#1081#1083#1072
        TabOrder = 3
        OnClick = btnLoadFromFileClick
      end
      object cbWabcoSens: TCheckBox
        Left = 432
        Top = 96
        Width = 105
        Height = 17
        Caption = #1044#1072#1090#1095#1080#1082#1080' Wabco'
        TabOrder = 4
        Visible = False
      end
      object cbWabcoRcu: TCheckBox
        Left = 432
        Top = 120
        Width = 105
        Height = 17
        Caption = #1055#1044#1059' Wabco'
        TabOrder = 5
        Visible = False
      end
      object BitBtn1: TBitBtn
        Left = 540
        Top = 8
        Width = 121
        Height = 33
        Caption = #1057#1073#1088#1086#1089' '#1082#1086#1085#1092#1080#1075#1091#1088#1072#1094#1080#1080
        TabOrder = 6
        OnClick = BitBtn1Click
      end
    end
  end
  object btnSaveLevel: TBitBtn
    Left = 567
    Top = 508
    Width = 100
    Height = 25
    Caption = #1057#1086#1093#1088#1072#1085#1080#1090#1100
    TabOrder = 2
    OnClick = btnSaveLevelClick
  end
  object GroupBox1: TGroupBox
    Left = 312
    Top = 500
    Width = 233
    Height = 41
    TabOrder = 3
    object btnConfig: TRadioButton
      Left = 8
      Top = 16
      Width = 113
      Height = 17
      Caption = #1056#1077#1078#1080#1084' '#1082#1086#1085#1092#1080#1075'.'
      TabOrder = 0
      OnClick = btnConfigClick
    end
    object btnWorkMode: TRadioButton
      Left = 112
      Top = 16
      Width = 113
      Height = 17
      Caption = #1056#1072#1073#1086#1095#1080#1081' '#1088#1077#1078#1080#1084
      TabOrder = 1
      OnClick = btnWorkModeClick
    end
  end
  object TimerParametr: TTimer
    Enabled = False
    Interval = 100
    OnTimer = TimerParametrTimer
    Left = 288
  end
  object TimerMoveUp: TTimer
    Enabled = False
    Interval = 100
    OnTimer = TimerMoveUpTimer
    Left = 208
  end
  object TimerMoveDown: TTimer
    Enabled = False
    Interval = 100
    OnTimer = TimerMoveDownTimer
    Left = 248
  end
  object SaveDialog1: TSaveDialog
    DefaultExt = 'dat'
    Filter = 'dat|*.dat'
    Left = 415
    Top = 3
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'dat'
    Filter = 'dat|*.dat'
    Left = 447
    Top = 3
  end
end
