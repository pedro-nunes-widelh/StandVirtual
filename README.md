# Stand Virtual — Car Listings Scraper & Report Automation

A UiPath RPA process built on the **Robotic Enterprise Framework (REFramework)** that searches for used and new car listings on [Standvirtual](https://www.standvirtual.com/carros/) by make and model, extracts all paginated results into an Excel report, and emails the report via Outlook Desktop.

## What It Does

1. **Initializes the browser** — Loads configuration from `Data/Config.json`, terminates any leftover Microsoft Edge processes, opens Standvirtual in Microsoft Edge (maximized), and dismisses the cookie consent banner (rejecting optional cookies) if shown.
2. **Prompts for search criteria** — Asks the user interactively for a car **Marca** (make, e.g. `Audi`) and **Modelo** (model, e.g. `A3`), then normalizes both values for URL routing (lowercase, spaces replaced with `-`). If either input is empty or cancelled, the process ends gracefully.
3. **Navigates and validates results** — Opens `https://www.standvirtual.com/carros/<marca>/<modelo>` and verifies that:
   - Standvirtual resolved to the requested make/model page (otherwise throws a `BusinessRuleException`).
   - At least one listing is available (otherwise throws a `BusinessRuleException`).
4. **Extracts and parses all listings** — Scrapes every car listing card across all result pages (automatically following pagination) and parses each listing into a structured table with the following columns:
   - `Marca`
   - `Modelo`
   - `Descrição`
   - `Nº de km`
   - `Combustível` (`Gasolina`, `Diesel`, `Híbrido`, `Elétrico`, `GPL`)
   - `Ano`
   - `Preço`
5. **Exports to Excel** — Saves the extracted table (with headers) to the `Resultados` sheet in:
   ```text
   Data/Excel/<marca>_<modelo>_<yyyy-MM-dd>.xlsx
   ```
6. **Emails the report** — Sends the generated `.xlsx` file as an attachment via **Outlook Desktop** to the recipient configured in `Data/Config.json` (`Email`), with the subject `Desafio Stand: <yyyy-MM-dd HH:mm:ss>`.
7. **Cleans up** — Closes the Microsoft Edge session (falling back to killing `msedge` if graceful shutdown fails).

## Project Structure

```text
Stand Virtual/
├── Main.xaml                            # REFramework state machine (single-transaction linear flow)
├── project.json                         # UiPath project metadata & NuGet dependencies
├── Data/
│   ├── Config.json                      # Process settings (URL, recipient email) and constants
│   └── Excel/                           # Generated Excel reports (<marca>_<modelo>_<date>.xlsx)
├── Common/
│   ├── Marca_Modelo_Input.xaml          # Input dialogs and URL normalization for Marca & Modelo
│   ├── Write_Excel_DataTable.xaml       # Writes extracted results to Data/Excel/*.xlsx
│   └── Send_Email.xaml                  # Sends the Excel report via Outlook Desktop
├── Website/
│   ├── Website_Open.xaml                # Opens Standvirtual in Edge and handles cookie prompt
│   ├── Website_NavigateTo.xaml          # Navigates to make/model URL and validates listing count
│   ├── Website_Extract_DataTable.xaml   # Paginated scraping and regex parsing of car listings
│   └── Website_Close.xaml               # Closes the Edge browser window
├── Framework/                           # REFramework workflows (Init, GetTransactionData, Process, etc.)
├── Tests/                               # UiPath test cases and test data
└── Exceptions_Screenshots/              # Screenshots captured automatically on system exceptions
```

## Configuration

Edit `Data/Config.json` before running:

| Section | Key | Description |
|---|---|---|
| `Settings` | `StandVirtualURL` | Base URL for Standvirtual car searches (default: `https://www.standvirtual.com/carros/`). |
| `Settings` | `Email` | Destination email address that receives the generated Excel report. |
| `Settings` | `logF_BusinessProcessName` | Business process name attached to UiPath log fields. |
| `Constants` | `MaxRetryNumber` | Number of in-process retries on system exceptions (default: `0`). |
| `Constants` | `ExScreenshotsFolderPath` | Folder where system exception screenshots are saved (`Exceptions_Screenshots`). |

## Prerequisites

- **OS / Runtime**: Windows with UiPath Studio / Robot supporting `.NET 10.0` (built with Studio `27.0.208.0`).
- **Browser**: Microsoft Edge with the UiPath Browser Extension installed and enabled.
- **Email Client**: Microsoft Outlook Desktop installed and signed in with an active mail profile.
- **Execution Mode**: Foreground / attended (`requiresUserInteraction: true`), as the process prompts the user for `Marca` and `Modelo`.

## Exception Handling

- **Business Rule Exceptions** (not retried):
  - Requested make/model is not found on Standvirtual (URL mismatch/redirect).
  - Zero listings are available for the requested car.
  - No rows are returned by table extraction.
- **System Exceptions**:
  - A screenshot is captured in `Exceptions_Screenshots/`, Microsoft Edge is closed/killed, and the transaction is retried if `MaxRetryNumber > 0`.

## For Coding Agents

The REFramework guide for coding agents is located at `Framework/AGENTS.md` (with an identical `Framework/CLAUDE.md`), kept inside `Framework/` because UiPath Studio replaces root-level `AGENTS.md`/`CLAUDE.md` files when creating a project.
