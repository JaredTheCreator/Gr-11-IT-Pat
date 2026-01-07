program FIT4LIVING_p;

uses
  Vcl.Forms,
  Signup_u in 'Signup_u.pas' {frmSignup},
  Login_u in 'Login_u.pas' {frmLogin},
  Databases_u in 'Databases_u.pas' {frmData},
  Admin_u in 'Admin_u.pas' {frmAdmin},
  Client_u in 'Client_u.pas' {frmClient},
  Coach_u in 'Coach_u.pas' {frmCoach},
  Workout_u in 'Workout_u.pas' {frmWorkout},
  Library_u in 'Library_u.pas' {frmLibrary},
  Create_u in 'Create_u.pas' {frmWOCreate},
  Personal_u in 'Personal_u.pas' {frmPersonal};

{$R *.res}

begin
  Application.Initialize;
  Application.MainFormOnTaskbar := True;
  Application.CreateForm(TfrmLogin, frmLogin);
  Application.CreateForm(TfrmSignup, frmSignup);
  Application.CreateForm(TfrmData, frmData);
  Application.CreateForm(TfrmAdmin, frmAdmin);
  Application.CreateForm(TfrmClient, frmClient);
  Application.CreateForm(TfrmCoach, frmCoach);
  Application.CreateForm(TfrmWorkout, frmWorkout);
  Application.CreateForm(TfrmLibrary, frmLibrary);
  Application.CreateForm(TfrmWOCreate, frmWOCreate);
  Application.CreateForm(TfrmPersonal, frmPersonal);
  Application.Run;
end.
