unit _601_CvTool_OverviewForm;

{
  _601 - design surface streamed from the .lfm; this unit only supplies the
  page factory and starts the shared CVTool surface.

  The form now owns the frame through the .lfm (`inline Surface: TCVSurface`),
  so the window's real layout and every standard control live in the two
  design files: this form's .lfm and Common\CvToolDemo.Surface.lfm.
}

{$MODE DELPHI}{$H+}

interface

uses
  Classes, SysUtils, Forms,
  CvToolDemo.Page, CvToolDemo.Surface,
  _601_CvTool_OverviewPage;

type
  TCV601Form = class(TForm)
    Surface: TCVSurface;
  public
    { Attaches the page factory to the streamed surface and runs it. }
    procedure SetupDemo;
  end;

var
  DemoForm: TCV601Form;

implementation

{$R *.lfm}

procedure TCV601Form.SetupDemo;
begin
  Surface.AttachHost(Self, @CreatePage);
  Surface.Execute;
end;

end.