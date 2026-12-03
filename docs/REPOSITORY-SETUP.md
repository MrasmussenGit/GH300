# Set up your own StudyDesk practice repository

[Back to START HERE](../README.md#1-get-ready---once) - Step 1: Get ready.

## What you are doing and why

You will create **one repository for your study work under your existing personal
GitHub account**, then put a copy of the StudyDesk starter code in it.
You do not need to create another GitHub account or an Azure resource.

- A **repository** holds the project files and their saved change history.
- Your **local folder** is the copy you edit and run on your computer.
- Your **GitHub repository** is the online copy where you will save code changes
  and practice pull requests and Copilot review.
- **Clone** means download a repository and its history to a local folder.
- **Commit** means save a reviewed set of file changes in local Git history.
- **Push** means send those commits to your GitHub repository. It does not
  publish a running website or deploy the app.

Your own copy lets you experiment without changing the course starter.
Use made-up practice data, even in a private repository.

**Already have a personal repository for this project?** Do step 1 and the
verification in steps 5-6. If the owner and destination are correct, keep using
it. Do not create a duplicate or change its Git connections just to follow this
guide.

## 1. Check the account and starting files

In your browser, sign into [GitHub.com](https://github.com) with your personal
account. Check your profile picture/account menu before creating anything.

You also need Git installed on your computer for these steps. In a PowerShell
terminal, check:

```powershell
git --version
```

If Git is missing, install [Git for Windows](https://git-scm.com/downloads/win)
according to your device's policies, then reopen the terminal.

The **starter repository** is the GitHub project from which you obtained this
README. You will need its HTTPS clone URL if you have not downloaded the files
yet, or if you used **Download ZIP** rather than `git clone`.

## 2. Create an empty repository in your personal account

1. In your browser, open [Create a new repository](https://github.com/new).
2. Set **Owner** to your personal GitHub username, not an organization.
3. Use a name such as **gh300-practice**.
4. Choose **Private** unless you deliberately want to share your practice code.
5. Leave the options to add a README, .gitignore, and license **unselected**.
   The starter already has project files; you want an empty destination, not
   a second independently initialized project.
6. Click **Create repository**.
7. Copy its **HTTPS** repository URL from the setup page. This is your
   destination URL, not the starter URL.

**Success looks like:** the page shows `your-username/gh300-practice`, the intended
visibility, and instructions for adding code to an empty repository.

Do not clone this empty repository and expect StudyDesk to be there yet.
The next steps put the starter code into it.

## 3. Open your local starter copy

Choose **one** route:

- **You already cloned the starter:** open that existing folder in VS Code.
  Keep any changes you have made; do not delete the folder or reclone over it.
- **You used Code > Download ZIP:** keep the extracted folder unchanged.
  A ZIP contains the files, but not the saved Git changes needed for the later
  steps. Follow the download instructions below to get a separate working copy.
  Your edits and saved study progress will stay in the old folder; they are not
  transferred automatically. If you have either, get help transferring them
  before continuing to step 4.
- **You have not downloaded the starter:** follow the download instructions
  below.

**Download with Git (for the ZIP and not-yet-downloaded options):**

1. On the **starter's** GitHub page, click **Code > HTTPS** and copy the URL.
   Do not use the empty personal repository from step 2.
2. Open PowerShell in the folder where you keep projects, **not inside your
   extracted ZIP folder**.
3. Run these commands, replacing the example URL with the URL you copied:

   ```powershell
   git clone https://github.com/STARTER-OWNER/STARTER-REPOSITORY.git GH300-Practice
   Set-Location .\GH300-Practice
   ```

   This creates a new folder named **GH300-Practice**. If that name is already
   in use, choose a different name in both commands. Do not delete or overwrite
   the existing folder.
4. In VS Code, choose **File > Open Folder** and open the new folder.

**Continue here if you already cloned the starter, or after the download above.**

Open **Terminal > New Terminal** in VS Code, using PowerShell at the project
root: the folder containing README.md, src, and scripts.

## 4. Point your local copy at your own GitHub repository

Git calls a saved connection to an online repository a **remote**. A freshly
cloned project normally calls its source connection **origin**. We will preserve
that connection under the name **starter**, then make **origin** point at your
personal practice repository.

First inspect the current connections and local changes:

```powershell
git remote -v
git status --short
```

If `origin` already points to your personal practice repository, **skip the next
two commands**. If the connections are unexpected or a connection named
`starter` already exists, stop and ask for help
rather than changing them blindly.

For a normal clone whose `origin` still points at the course starter:

```powershell
git remote rename origin starter
git remote add origin https://github.com/YOUR-USERNAME/gh300-practice.git
```

Replace the example URL with the personal repository's HTTPS URL from step 2.
These commands change Git's saved destinations; they do not delete your files
or send anything to GitHub yet. Do not paste passwords or tokens into the URL.

## 5. Verify the destination and review what will be shared

Run:

```powershell
git remote -v
git status --short
git ls-files
```

Before continuing, verify:

- `origin` points to **your personal username and your practice repository**.
- `starter`, if present, points to the original course repository.
- The tracked-file list contains project code and documentation, not passwords,
  tokens, personal evidence, or employer material.
- Generated build folders and learner storage are excluded by the supplied
  .gitignore. Git ignore rules do **not** remove files already tracked, so do not
  assume the rule alone proves a file cannot be uploaded.

Do not open learner storage to check its contents. Review file names and use
synthetic data only. If sensitive or unexpected files are tracked, stop before
pushing and ask for help; deleting them from the current folder does not
necessarily remove them from existing Git history.

If you have intentional local edits, review them in VS Code's **Source Control**
view, stage only the intended files, and commit them with a descriptive message.
Do not discard edits to get a clean status. The initial starter history can be
pushed without making another commit if there are no new changes to save.

## 6. Send the reviewed code to your repository

Only after verifying `origin` in step 5, run:

```powershell
git push -u origin HEAD
```

This sends the current branch's committed history to your personal repository
and remembers its destination. It does not send unsaved edits or uncommitted
changes. Follow the official GitHub authentication flow if prompted; never put
credentials into StudyDesk or an AI prompt.

If Git reports an error, stop and inspect it. Do not use a force push to work
around an unexpected repository state.

Refresh your repository page on GitHub. You should now see README.md, src,
scripts, and docs. Confirm the owner and visibility again. This is where your
later practice branches and pull requests belong, not the course starter.

## 7. Return to the app startup instructions

Repository setup is complete. You have **not** deployed or started StudyDesk yet.

[Back to START HERE](../README.md#2-start-the-workbook) - Step 2: Start the workbook.
Build, test, and run, open **http://localhost:5080**, and click
**Begin L01**. No need to repeat repository setup for every study session.

## How you will use this repository during labs

1. Before a coding exercise, use VS Code Source Control to create a named branch,
   for example `lab-02-ticket-search`. A branch keeps that change separate from
   your baseline code.
2. Make the guided change, inspect Copilot's edits, and run the relevant checks.
3. Review and commit only the intended code, test, and documentation changes.
   Keep private study notes and generated data out of Git.
4. Push the practice branch to your own repository. When L06 introduces pull
   requests, open one there to compare and review changes before merging.
   Native Copilot review still depends on your plan and policy.
5. Record learning evidence inside the local workbook. GitHub backs up your
   pushed code history, **not your ignored local study progress**; use the app's
   separate progress export when you want that backup.

These are the overall roles of Git and GitHub. The labs will guide the feature
work; you do not need to learn every Git command before beginning L01.
