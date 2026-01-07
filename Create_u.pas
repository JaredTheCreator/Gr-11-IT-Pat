unit Create_u;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.Grids, Vcl.DBGrids, Workout_u, Data.Win.ADODB;

type
  TfrmWOCreate = class(TForm)
    btn: TButton;
    DBGrid1: TDBGrid;
    rgType: TRadioGroup;
    btnBack: TButton;
    btnClose: TButton;
    pnlCreate: TPanel;
    rgDiff: TRadioGroup;
    memCreate: TMemo;
    lblPersonal: TLabel;
    rgDay: TRadioGroup;
    lblWOnew: TLabel;
    procedure btnClick(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnBackClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmWOCreate: TfrmWOCreate;

implementation

uses databases_u;

{$R *.dfm}

procedure TfrmWOCreate.btnBackClick(Sender: TObject);
begin
 //Goes to next form
 self.Hide;
 frmWorkout.Show;
end;

procedure TfrmWOCreate.btnClick(Sender: TObject);
var
  WorkoutsBeginner, WorkoutsIntermediate, WorkoutsExpert: array[0..7] of string;
  sWorkout, sDayPlan, sDiff: string;


begin

sDiff := Inttostr(rgDiff.ItemIndex);

//Validation check
if rgdiff.ItemIndex = -1 then
 begin
   ShowMessage('Options Not Selected') ;
 end
 else
 if rgDay.ItemIndex = -1 then
 begin
   ShowMessage('Options Not Selected') ;
 end
 else
 if rgType.ItemIndex = -1 then 
 begin
   ShowMessage('Options Not Selected') ;
   exit
 end
 else
 begin

//Array Workouts for Beginner

  WorkoutsBeginner[0] := 'Biceps Beginner: 3 sets of 12 reps of Bicep Curls';
  WorkoutsBeginner[1] := 'Triceps Beginner: 3 sets of 10 reps of Tricep Dips';
  WorkoutsBeginner[2] := 'Forearms Beginner: 3 sets of 15 reps of Wrist Curls';
  WorkoutsBeginner[3] := 'Back Beginner: 3 sets of 10 reps of Back Extensions';
  WorkoutsBeginner[4] := 'Shoulder Beginner: 3 sets of 12 reps of Shoulder Press';
  WorkoutsBeginner[5] := 'Abs Beginner: 3 sets of 20 reps of Crunches';
  WorkoutsBeginner[6] := 'Quads Beginner: 3 sets of 15 reps of Squats';
  WorkoutsBeginner[7] := 'Calves Beginner: 3 sets of 25 reps of Calf Raises';

//Array Workouts for Intermediate

  WorkoutsIntermediate[0] := 'Biceps Intermediate: 4 sets of 10 reps of Bicep Curls';
  WorkoutsIntermediate[1] := 'Triceps Intermediate: 4 sets of 12 reps of Tricep Dips';
  WorkoutsIntermediate[2] := 'Forearms Intermediate: 4 sets of 15 reps of Wrist Curls';
  WorkoutsIntermediate[3] := 'Back Intermediate: 4 sets of 10 reps of Deadlifts';
  WorkoutsIntermediate[4] := 'Shoulder Intermediate: 4 sets of 12 reps of Shoulder Press';
  WorkoutsIntermediate[5] := 'Abs Intermediate: 4 sets of 25 reps of Crunches';
  WorkoutsIntermediate[6] := 'Quads Intermediate: 4 sets of 15 reps of Lunges';
  WorkoutsIntermediate[7] := 'Calves Intermediate: 4 sets of 25 reps of Calf Raises';

//Array Workouts for Expert

  WorkoutsExpert[0] := 'Biceps Expert: 5 sets of 8 reps of Heavy Bicep Curls';
  WorkoutsExpert[1] := 'Triceps Expert: 5 sets of 10 reps of Close-Grip Bench Press';
  WorkoutsExpert[2] := 'Forearms Expert: 5 sets of 20 reps of Wrist Curls';
  WorkoutsExpert[3] := 'Back Expert: 5 sets of 8 reps of Heavy Deadlifts';
  WorkoutsExpert[4] := 'Shoulder Expert: 5 sets of 10 reps of Military Press';
  WorkoutsExpert[5] := 'Abs Expert: 5 sets of 30 reps of Leg Raises';
  WorkoutsExpert[6] := 'Quads Expert: 5 sets of 10 reps of Squat Jumps';
  WorkoutsExpert[7] := 'Calves Expert: 5 sets of 30 reps of Heavy Calf Raises';

//RadioGroup



  case rgdiff.ItemIndex of
    0: sWorkout := WorkoutsBeginner[rgdiff.ItemIndex];   // Beginner
    1: sWorkout := WorkoutsIntermediate[rgdiff.ItemIndex]; // Intermediate
    2: sWorkout := WorkoutsExpert[rgdiff.ItemIndex];
  end;

  // Determine the day plan based on selection
  case rgDay.ItemIndex of
    0: sDayPlan := '2-Day Plan: Workout on Monday and Thursday';
    1: sDayPlan := '3-Day Plan: Workout on Monday, Wednesday, and Friday';
    2: sDayPlan := '5-Day Plan: Workout from Monday to Friday';
    3: sDayPlan := '7-Day Plan: Workout every day';
  end;

  // Display the selected workout and day plan in Memo and Database

 memCreate.Lines.Add('Your New Created Workout Plan');
 memCreate.Lines.Add('=====================================');
 memCreate.Lines.Add('Workout: ' + sWorkout ) ;
 memCreate.Lines.Add('Day Plan: ' + sDayPlan);

   // Insert the new workout into the Personal table
  with frmData do
  begin

  WCTable.Insert;
  WCTable['Type'] := sWorkout;
  WCTable['Plan'] := sDayPlan;
  WCTable['Difficulty'] := sDiff;


  WCTable.Post; // Save the record


 
  end;
 end

end;

procedure TfrmWOCreate.btnCloseClick(Sender: TObject);
begin
// Closes App
Application.Terminate;
end;

end.
