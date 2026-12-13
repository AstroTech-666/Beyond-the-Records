# Beyond the Records
### Turning overlooked public disclosures into accessible, structured data.

Public information is not always accessible information.

Thousands of reports contain valuable data about government revenues, corporate payments, and natural resource extraction. Yet much of this information remains buried in lengthy PDF documents, making it difficult to extract, compare, and analyze.

**Beyond the Records** is a PDF table extraction application that helps transform these documents into structured, editable datasets. It reduces the manual work required to access information that already exists but is often difficult to use.

Built around the idea that important information should not disappear simply because it is buried in reports, the application makes document-based data easier to recover and work with.

## The Problem

Public disclosures are intended to make information available. However, publishing a report does not guarantee that its contents are easy to access or analyze.

Reports containing information about payments to governments by oil, gas, and mining companies can span multiple pages and contain extensive tables. Manually transcribing this information across hundreds of documents is time-consuming and introduces opportunities for errors.

As a result, valuable public data can remain underused, even when the original documents are freely available.

## The Solution

Beyond the Records provides a streamlined way to extract tabular information from PDF reports and convert it into structured data.

Instead of manually copying information from documents into spreadsheets, users can extract, inspect, edit, and export tables through a single interface.

### Key Features

- **PDF Table Extraction:** Extract tables directly from PDF documents.
- **Flexible Page Selection:** Process individual pages, multiple selected pages, or entire page ranges.
- **Custom Table Extraction:** Specify a particular area of a page when a document contains multiple tables.
- **Interactive Data Inspection:** View and edit extracted tables before exporting.
- **CSV Export:** Download structured datasets for further analysis.
- **Browser-Based Workflow:** Handle extraction and verification within one application.

## How It Works

### 1. Upload a PDF

Select and upload a PDF report containing tabular information.

### 2. Extract Tables

Enter the page numbers you want to process and select **Scrape**.

Multiple pages can be processed simultaneously:
- Separate page numbers with commas: `1,5,8`
- Specify a page range: `5:42`

If a page contains multiple tables, use **Custom Scrape** to specify the region containing the table. Custom extraction is performed one page at a time.

### 3. Inspect and Export Data

Review the extracted information in the interactive table. Edit the results where necessary, then download the data as a CSV file or copy it into a spreadsheet application.

## Why It Matters

Making information public is only the first step toward transparency.

Researchers, journalists, civil society organizations, and open-data advocates need practical ways to turn published information into something they can actually investigate.

By reducing the effort required to extract data from existing reports, Beyond the Records helps make overlooked public information more accessible and usable.

Its purpose is not simply to extract tables. It is to reduce the gap between information being published and information being usable.

## Limitations

The application relies on Tabula to detect and extract tables from PDFs. Extraction accuracy depends on the document's layout and table structure.

- Rows and columns may not always align correctly.
- Extracted results should be checked against the original document.
- Image-based PDFs are not supported by the standard extraction workflow.

The application facilitates data extraction; it does not independently verify the accuracy of the source documents or extracted information.

## Technology

- **R Shiny:** Interactive web application.
- **Tabula:** PDF table extraction.
- **tabulizer:** R interface for Tabula.

## Acknowledgements

This project builds on the work of the Tabula and rOpenSci teams. The original application was developed by the Natural Resource Governance Institute (NRGI), with feedback from the Publish What You Pay - Canada team, Kate Vang from ONE, and NRGI colleagues.

The original project demonstrated how document extraction could support the collection of data from Canadian Extractive Sector Transparency Measures Act (ESTMA) reports.

## Project Context

**After the Headlines:** Important information can remain buried in public records long after the original reports and issues have disappeared from public attention.

Beyond the Records explores how making existing information easier to extract and analyze can help address that gap.