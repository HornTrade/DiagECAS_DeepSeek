object FormRoadTestOffLine: TFormRoadTestOffLine
  Left = 514
  Top = 159
  BorderIcons = [biSystemMenu, biMinimize]
  BorderStyle = bsSingle
  Caption = #1058#1077#1083#1077#1084#1077#1090#1088#1080#1103' ('#1092#1072#1081#1083')'
  ClientHeight = 546
  ClientWidth = 832
  Color = clBtnFace
  Font.Charset = DEFAULT_CHARSET
  Font.Color = clWindowText
  Font.Height = -11
  Font.Name = 'MS Sans Serif'
  Font.Style = []
  OldCreateOrder = False
  Position = poDesktopCenter
  OnShow = FormShow
  PixelsPerInch = 96
  TextHeight = 13
  object PageControl1: TPageControl
    Left = 0
    Top = 0
    Width = 832
    Height = 546
    ActivePage = TabSheet1
    Align = alClient
    TabOrder = 0
    object TabSheet1: TTabSheet
      Caption = #1043#1088#1072#1092#1080#1082#1080
      object btnLoad: TBitBtn
        Left = 680
        Top = 208
        Width = 75
        Height = 25
        Caption = #1048#1079' '#1092#1072#1081#1083#1072'...'
        TabOrder = 0
        OnClick = btnLoadClick
      end
      object BitBtn2: TBitBtn
        Left = 680
        Top = 240
        Width = 75
        Height = 25
        Caption = #1047#1072#1082#1088#1099#1090#1100
        TabOrder = 1
        OnClick = BitBtn2Click
      end
      object Chart1: TChart
        Left = 3
        Top = 0
        Width = 665
        Height = 516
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
        TabOrder = 2
        OnMouseMove = Chart1MouseMove
        object Series1: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = clRed
          LinePen.Color = clRed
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
          SeriesColor = clGray
          LinePen.Color = clGray
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
        object Series3: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = 4227200
          LinePen.Color = 4227200
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
        object Series4: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = clBlack
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
        object Series5: TFastLineSeries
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
        object Series6: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = 16512
          LinePen.Color = 16512
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
        object Series7: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = 8421440
          LinePen.Color = 8421440
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
        object Series8: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = clFuchsia
          LinePen.Color = clFuchsia
          XValues.DateTime = False
          XValues.Name = 'X'
          XValues.Multiplier = 1.000000000000000000
          XValues.Order = loAscending
          YValues.DateTime = False
          YValues.Name = 'Y'
          YValues.Multiplier = 1.000000000000000000
          YValues.Order = loNone
        end
        object Series9: TFastLineSeries
          Marks.ArrowLength = 8
          Marks.Visible = False
          SeriesColor = clAqua
          LinePen.Color = clAqua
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
      object GroupBox1: TGroupBox
        Left = 671
        Top = -5
        Width = 150
        Height = 198
        Color = clBtnFace
        ParentColor = False
        TabOrder = 3
        object LabelTime: TLabel
          Left = 3
          Top = 179
          Width = 49
          Height = 13
          Caption = 'LabelTime'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label4: TLabel
          Left = 21
          Top = 60
          Width = 92
          Height = 13
          Caption = #1044#1072#1090#1095#1080#1082' 1 ('#1092#1080#1083#1100#1090#1088')'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlack
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label5: TLabel
          Left = 21
          Top = 76
          Width = 92
          Height = 13
          Caption = #1044#1072#1090#1095#1080#1082' 2 ('#1092#1080#1083#1100#1090#1088')'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clBlue
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label6: TLabel
          Left = 21
          Top = 92
          Width = 48
          Height = 13
          Caption = #1057#1082#1086#1088#1086#1089#1090#1100
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4210816
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label1: TLabel
          Left = 21
          Top = 12
          Width = 95
          Height = 13
          Caption = #1047#1072#1076#1072#1085#1085#1099#1081' '#1091#1088#1086#1074#1077#1085#1100
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clRed
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label2: TLabel
          Left = 20
          Top = 29
          Width = 78
          Height = 13
          Caption = #1044#1072#1090#1095#1080#1082' 1 ('#1040#1062#1055')'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clGray
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label3: TLabel
          Left = 20
          Top = 45
          Width = 78
          Height = 13
          Caption = #1044#1072#1090#1095#1080#1082' 2 ('#1040#1062#1055')'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 4227200
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label7: TLabel
          Left = 21
          Top = 108
          Width = 25
          Height = 13
          Caption = #1055#1044#1059
          Font.Charset = DEFAULT_CHARSET
          Font.Color = 8421440
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object Label8: TLabel
          Left = 21
          Top = 124
          Width = 113
          Height = 13
          Caption = #1041#1069#1050': EV = Off, AV = Off'
          Font.Charset = DEFAULT_CHARSET
          Font.Color = clFuchsia
          Font.Height = -11
          Font.Name = 'MS Sans Serif'
          Font.Style = []
          ParentFont = False
        end
        object chb4: TCheckBox
          Left = 3
          Top = 59
          Width = 17
          Height = 17
          TabOrder = 0
          OnClick = chb1Click
        end
        object chb5: TCheckBox
          Left = 3
          Top = 75
          Width = 17
          Height = 17
          TabOrder = 1
          OnClick = chb1Click
        end
        object chb6: TCheckBox
          Left = 3
          Top = 91
          Width = 17
          Height = 17
          TabOrder = 2
          OnClick = chb1Click
        end
        object chb1: TCheckBox
          Left = 3
          Top = 11
          Width = 17
          Height = 17
          TabOrder = 3
          OnClick = chb1Click
        end
        object chb2: TCheckBox
          Left = 3
          Top = 27
          Width = 17
          Height = 17
          TabOrder = 4
          OnClick = chb1Click
        end
        object chb3: TCheckBox
          Left = 3
          Top = 43
          Width = 17
          Height = 17
          TabOrder = 5
          OnClick = chb1Click
        end
        object chb7: TCheckBox
          Left = 3
          Top = 107
          Width = 17
          Height = 17
          TabOrder = 6
          OnClick = chb1Click
        end
        object chb8: TCheckBox
          Left = 3
          Top = 123
          Width = 17
          Height = 17
          TabOrder = 7
          OnClick = chb1Click
        end
      end
    end
  end
  object OpenDialog1: TOpenDialog
    DefaultExt = 'isp'
    Filter = 'isp|*.isp'
    Left = 632
  end
end
