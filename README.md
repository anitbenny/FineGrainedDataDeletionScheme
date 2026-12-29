# Smart Wipe — Fine-Grained Data Deletion Scheme

An ASP.NET Web Forms demonstration of encrypted file storage, selective data-block deletion, and an auditor verification workflow. Users can delete selected blocks instead of removing an entire file, then view the auditor's result.

## Features and roles

| Role | Features |
| --- | --- |
| User | Register, upload files, download remaining content, select blocks for deletion, and view verification results. |
| Admin | Activate or block users, inspect file ownership, and view remaining block counts. |
| Auditor | Review pending deletion records and investigate aborted deletions. |

## How it works

1. A user uploads a file. The application saves the original in `Content/` and splits it into 10 blocks.
2. Each block is encrypted using AES and stored in `encrypt/`.
3. SQL Server stores file/block metadata, an aggregate `idSum` with an ECDSA signature, and counters used by the Counting Bloom Filter workflow.
4. The user selects blocks to delete. The application checks the stored signature, updates its metadata and counters, deletes selected encrypted blocks, and creates verification records.
5. The auditor reviews those records and marks verification as successful or failed.
6. A download decrypts and combines the remaining blocks, writing the result to `Decrypt/`.

The application uses the local web server filesystem for storage. The current code does not require a cloud storage account or a blockchain node; Nethereum is used for signature operations.

## Technology

- ASP.NET Web Forms, primarily C#, with a VB.NET auditor landing page
- .NET Framework 4.6.1 target
- SQL Server through ADO.NET (`System.Data.SqlClient`)
- AES encryption and ECDSA signatures
- Bootstrap, jQuery, CSS, and JavaScript templates
- Runtime libraries in `Bin/`, with package declarations in `packages.config`

This is a **Web Site** project, with no `.csproj` or `.sln` included. It is not an ASP.NET Core application and does not use `dotnet run`.

## Project layout

```text
SignIn/                         Login and registration
Admin/                          Administration pages
User/                           Upload, download, deletion, and status pages
Auditor/                        Verification pages
App_Code/                       Database, encryption, and signature helpers
Bin/                            Existing runtime assemblies
Content/                        Local original uploads and plaintext fragments
encrypt/                        Local encrypted fragments
Decrypt/                        Local reconstructed downloads
db/                             Local SQL Server database files
Web.config                      ASP.NET application configuration
ConnectionStrings.example.config  Shareable connection configuration example
ConnectionStrings.local.config    Private local settings (ignored by Git)
```

## Run locally

### 1. Prerequisites

- Windows with Visual Studio and ASP.NET/.NET Framework web development support.
- The .NET Framework targeting components required by the project's 4.6.1 target.
- IIS Express or IIS with ASP.NET enabled.
- A SQL Server instance containing this application's database.

### 2. Configure the database

**A fresh clone does not include a populated database or a schema initialization script.** Obtain a compatible database through a private channel before running the application. The existing project owner's local database files are deliberately excluded from Git.

Using SQL Server Management Studio, attach or restore a compatible database as appropriate for your environment. The default database name used by this project is `PubliclyVerifiableAndEfficientFineGrained`.

Tables referenced by the application include `Login`, `UserRegister`, `cloud_Credential`, `upload`, `split`, `BitArray`, and `verification`. This list is not a complete schema: the original columns, identity definitions, and required initial records must also be present. In particular, the application expects initialized `BitArray` data and suitable login records.

### 3. Configure the connection

For a fresh clone, run this in the project root **only if the local configuration file does not already exist**:

```powershell
if (-not (Test-Path -LiteralPath ConnectionStrings.local.config)) {
    Copy-Item ConnectionStrings.example.config ConnectionStrings.local.config
}
```

Edit `ConnectionStrings.local.config` for your SQL Server instance and authentication method. The example uses Windows authentication. Keep real usernames and passwords only in the local file; never commit it.

`Web.config` loads this file through `configSource`, and `App_Code/dbconect.cs` reads the named `ProjectDatabase` connection. For the existing local checkout, its previous connection value has been preserved in this file; no database migration is required by this configuration change.

### 4. Open and run the site

1. In Visual Studio, use **File → Open → Web Site**, select **File System**, and choose this project folder.
2. Keep the existing `Bin/` assemblies available. They are intentionally included because this Web Site relies on them at runtime. Some bundled assembly versions differ from `packages.config`; do not blindly replace them with a package restore.
3. Ensure the web application identity can write to `Content/`, `encrypt/`, and `Decrypt/`. Empty folder placeholders are included in Git.
4. Set `SignIn/Home.aspx` as the start page, then run with IIS Express. With IIS, browse to `/SignIn/Home.aspx` beneath your application URL.
5. Use accounts from your privately configured database. Newly registered accounts start inactive; the administrator activates users through the user management page.

No npm installation is needed to serve the existing checked-in frontend assets. The template `node_modules/` directories are excluded from Git.

## Files intentionally excluded from GitHub

- `ConnectionStrings.local.config` and local environment files
- SQL Server database and backup files
- Original uploads, plaintext fragments, encrypted fragments, and reconstructed downloads
- Visual Studio caches, `node_modules/`, debug symbols, and machine-specific DLL refresh paths
- Disabled legacy `.exclude` pages

`.gitignore` does not remove these files from the local computer. The `.gitkeep` files preserve empty storage directories for a fresh clone. If static application assets are added to `Content/` later, add explicit exceptions to `.gitignore` for those assets.

## Upload to GitHub

Create an empty GitHub repository, then use Git or GitHub Desktop from this project folder. Review the staged files before committing. For command-line Git:

```powershell
git init
git add .
git status --short
git diff --cached --stat
# Review the staged files above before continuing.
git commit -m "Add Smart Wipe project"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPOSITORY.git
git push -u origin main
```

Replace the example URL with your own empty repository's URL. Do not force-add ignored files. **The GitHub browser upload form does not apply your local `.gitignore`: do not drag the entire project folder into it or upload a ZIP containing local data.**

## Preparation checks

The prepared site passed ASP.NET precompilation with the installed .NET Framework 4.8 compiler. Existing warnings include unused variables, obsolete startup-script calls, and an assembly-version assumption; the project still targets .NET Framework 4.6.1. A read-only check connected to the existing local SQL Server database and found the seven expected application tables. Git exclusion checks confirmed that local settings and stored data are excluded while runtime DLLs and directory placeholders are included.

These checks do not replace an end-to-end test of upload, deletion, and auditor verification. No application workflow that modifies the database was run during preparation.

## Current scope and limitations

This is a demonstration implementation, not a production-ready secure deletion service.

- Deleting encrypted blocks does not remove original uploads/plaintext fragments from `Content/` or previously reconstructed copies from `Decrypt/`. An auditor success status must not be interpreted as proof that every copy has been erased.
- File blocks are read and reconstructed as text. Start with text files; arbitrary binary formats are not handled reliably by this implementation.
- Very small or empty files may produce fewer than the 10 populated blocks expected by the upload code.
- Database operations use concatenated SQL, login passwords are handled directly, and access control needs further hardening before any public deployment.
- Database and filesystem updates are separate operations. A failed operation can require manual consistency checks.

Publishing the source on GitHub does not deploy the application. Keep real data and credentials private, and use a local demonstration environment.

## Manual smoke check

After configuring a private test database, check login, upload a non-sensitive text file large enough to create 10 populated blocks, download it, delete selected blocks, and review the result as an auditor. This workflow writes to the database and deletes selected test blocks, so use disposable test data.

## Third-party components

The repository contains third-party assemblies and frontend templates. Their original license notices and terms continue to apply. No new license is asserted for those components by this README.
