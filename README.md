# START HERE - StudyDesk GH-300 Practice

VS CODE: PRESS Ctrl+Shift+V TO VIEW FORMATTED MARKDOWN.
This is an editor shortcut, not a terminal command.

We will use **StudyDesk**, a ready-made C# / ASP.NET Core app, to practice
GitHub Copilot. It contains 10 labs, challenges, knowledge checks, and saved
progress. You do not create an app from scratch.

**No repository or local project folder is needed yet.** The setup below will
walk you through creating your practice repository and getting the starter files.

## 1. Get ready - once

Skip anything you have already completed.
In linked project docs, click **Back to START HERE** to return and continue.

- **GitHub account:** use your existing personal account, or
  [create one](https://github.com/signup).
- **Copilot access:** open [your account's Copilot settings](https://github.com/settings/copilot).
  An active plan or available Free access is enough to start; no paid trial is
  required.
  [New account or unsure what you see?](docs/ACCESS.md#check-your-copilot-access---what-to-look-for)
- **Tools:** .NET 10 SDK, VS Code, Microsoft's **C#** extension
  (`ms-dotnettools.csharp`), PowerShell, Git, and a browser.
  C# Dev Kit already includes C#.
  [Install/enable steps and how to find Program.cs](docs/GUIDE.md#prerequisites---what-you-need-before-starting).
- **Get the project:** [create your practice repository and get the starter files](docs/REPOSITORY-SETUP.md),
  then return here.

No Azure account or deployment is needed. StudyDesk itself needs no login.
Use synthetic data; never enter credentials into the workbook.

## 2. Start the workbook

**First time? Nothing needs to be built or running yet.**
These commands build, check, and start the supplied app; you do not write code.

1. In VS Code's **top menu bar**, choose **File > Open Folder**. Browse to the
   folder you just cloned (for example, **GH300-Practice**), select it, and click
   **Select Folder**. Open that folder's **root**, not a subfolder: README.md,
   src, and scripts should appear directly inside it in the Explorer on the left.
2. In the **top menu bar**, choose **Terminal > New Terminal**. If Terminal is
   hidden, look in the **...** overflow menu. A new terminal appears at the
   **bottom of VS Code**. Use **PowerShell**.
   It normally starts in the folder you opened. Run `Get-Location` to check:
   the path should be your cloned root folder, not src or docs.
   If it is correct, no directory change is needed. Otherwise, type
   `Set-Location "C:\path\to\GH300-Practice"` in that terminal and press Enter,
   replacing the example path with your cloned folder's actual full path.
   Run `Get-ChildItem` there: you should see README.md, src, and scripts before
   continuing.

**Before you run these commands, here is what to expect:**

- **Build** compiles the code: look for `Build succeeded` and the terminal prompt
  to return.
- **Test** checks behavior with isolated synthetic data: look for `PASS` and the
  terminal prompt to return.
- **Run (the last command)** starts StudyDesk as a local website at
  **http://localhost:5080**, using **Kestrel, the web server built into ASP.NET
  Core (.NET)**. You do not need IIS or a separate web-server installation.
  **It does not return to the terminal
  prompt while the app is running.** When you see
  `Now listening on: http://localhost:5080`, the app is ready; stop waiting and
  open that address in your browser. Leave the terminal open. Press Ctrl+C only
  when you want to stop the server and app.

If a command fails, stop and investigate before continuing.

Run **one command at a time at the terminal prompt**, pressing Enter and waiting
for success before running the next:

```powershell
dotnet build .\src\StudyDesk
powershell -ExecutionPolicy Bypass -File .\scripts\Smoke-Test.ps1
dotnet run --project .\src\StudyDesk
```

Open **http://localhost:5080** in your browser to see the StudyDesk home page.
[Need each step explained?](docs/GUIDE.md#startup-checklist---do-these-steps-now)

**Returning later?** If the app is still running, open its browser page rather
than starting another copy. If you stopped it without changing code, run only
the last command. Build and test again after code changes.

## 3. Begin L01

**You can stop reading this README now.** Switch to the StudyDesk browser tab
and click **Begin L01** on the home page. The app guides your study from here:

**Read a short section -> do its guided steps -> answer checks -> save notes.**

Save as `in-progress` to see quiz feedback. Mark complete after meeting the lab's
acceptance criteria and answering all checks correctly. Use conceptual mode for
tool steps you could not perform. Independent challenges are optional.
Then continue to L02; no need to read every reference document first.

**When do I come back here?** Only when you need the startup commands again
(for example, after stopping the server) or the help links below. You do not
need to return between labs. Next session, start the app if needed and resume
your current lab using its saved progress.

## Help - only when needed

- [Detailed setup, app reference, and progress backup/restore](docs/GUIDE.md)
- [Copilot access states, licenses, and sign-in safety](docs/ACCESS.md)
- [Official objective mapping](docs/OBJECTIVES.md)
- [Flexible study schedule](docs/STUDY-PLAN.md)
- [Project log: resume after a disconnected chat](docs/PROJECT-LOG.md)
