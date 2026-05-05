// MB Code 20260505
// Welcome to your new AL extension.
// Remember that object names and IDs should be unique across all extensions.
// AL snippets start with t*, like tpageext - give them a try and happy coding!

namespace DefaultPublisher.ALProject3;

using Microsoft.Sales.Customer;
using Microsoft.Finance.Dimension;
using Microsoft.Bank.BankAccount;
using Microsoft.Finance.GeneralLedger.Journal;
using Microsoft.Finance.Analysis.StatisticalAccount;
using Microsoft.Bank.Statement;
using Microsoft.Foundation.Period;
using Microsoft.Finance.GeneralLedger.Budget;
using Microsoft.Purchases.Document;
using Microsoft.Purchases.Posting;
using Microsoft.Purchases.History;
using Microsoft.Finance.GeneralLedger.Setup;

pageextension 50100 CustomerListExt extends "Customer List"
{
    trigger OnOpenPage();
    begin
        Message('App published: Hello world');
    end;
}


query 50105 bankAccount
{
    Caption = 'BA API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'bankAccount';
    EntitySetName = 'bankAccounts';
    QueryType = API;

    elements
    {
        dataitem(bankAccount; "Bank Account")
        {
            column(name; Name)
            {
            }
            column(bankAccountNo; "Bank Account No.")
            {
            }
            column(address; Address)
            {
            }
            column(iban; IBAN)
            {
            }
            column(phoneNo; "Phone No.")
            {
            }
            column(postCode; "Post Code")
            {
            }
            column(swiftCode; "SWIFT Code")
            {
            }
            column(systemId; SystemId)
            {
            }
            column(address2; "Address 2")
            {
            }
            column(bankAccPostingGroup; "Bank Acc. Posting Group")
            {
            }
            column(bankBranchNo; "Bank Branch No.")
            {
            }
            column(bankClearingCode; "Bank Clearing Code")
            {
            }
            column(lastDateModified; "Last Date Modified")
            {
            }
        }
    }
}

query 50104 DimSetAPI
{
    Caption = 'DS API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'dimset';
    EntitySetName = 'dimsets';
    QueryType = API;
    elements
    {
        dataitem(dimset; 480)
        {
            column(dsID; "Dimension Set ID") { }
            column(dCode; "Dimension Code") { }
            column(code; "Dimension Value Code") { }
        }
    }
}

query 50110 CustomerAPI
{
    Caption = 'DV API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'customer';
    EntitySetName = 'customers';
    QueryType = API;
    elements
    {
        dataitem(customer; 18)
        {
            column(cusID; SystemId) { }
            column(cusNo; "No.") { }
            column(name; Name) { }
            column(LMD; "Last Modified Date Time") { }

        }
    }
}


query 50109 VendorAPI
{
    Caption = 'DV API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'vendor';
    EntitySetName = 'vendors';
    QueryType = API;
    elements
    {
        dataitem(vendor; 23)
        {
            column(venID; SystemId) { }
            column(venNo; "No.") { }
            column(name; Name) { }
            column(LMD; "Last Modified Date Time") { }

        }
    }
}

query 50108 StatAccAPI
{
    Caption = 'DV API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'statAcc';
    EntitySetName = 'statAccs';
    QueryType = API;
    elements
    {
        dataitem(statAcc; 2632)
        {
            column(accID; SystemId) { }
            column(accNo; "No.") { }
            column(name; Name) { }
        }
    }
}

query 50103 AccountAPI
{
    Caption = 'DV API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'account';
    EntitySetName = 'accounts';
    QueryType = API;
    elements
    {
        dataitem(account; 15)
        {
            DataItemTableFilter = "Account Type" = filter("Posting");

            column(accID; SystemId) { }
            column(accNo; "No.") { }
            column(name; Name) { }
            column(LMD; "Last Modified Date Time") { }
        }
    }
}
query 50102 DimensionValueAPI
{
    Caption = 'DV API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'dimensionValue';
    EntitySetName = 'dimensionValues';
    QueryType = API;
    elements
    {
        dataitem(dimensionValue; 349)
        {
            DataItemTableFilter = "Dimension Value Type" = filter("Standard");
            column(sysID; SystemId) { }
            column(code; Code) { }
            column(dCode; "Dimension Code") { }
            column(name; Name) { }
            column(LMD; "Last Modified Date Time") { }
        }
    }
}

query 50106 StatisticalLedgerItemAPI
{
    Caption = 'SL API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'statisticalLedgerItem';
    EntitySetName = 'statisticalLedgerItems';
    QueryType = API;
    elements
    {
        dataitem(statisticalItem; 2633)
        {
            column(id; SystemId) { }
            column(entNo; "Entry No.") { }
            column(accNo; "Statistical Account No.") { }
            column(pDate; "Posting Date") { }
            column(docNo; "Document No.") { }
            column(desc; Description) { }
            column(amnt; Amount) { }
            column(dsID; "Dimension Set ID") { }
            column(trnNo; "Transaction No.") { }

        }
    }
}

query 50107 SourceCodeAPI
{
    Caption = 'SC API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'sourceCodeItem';
    EntitySetName = 'sourceCodeItems';
    QueryType = API;
    elements
    {
        dataitem(sourcecodeItem; 230)
        {
            column(sCode; Code) { }
            column(sDesc; Description) { }
            column(lmd; SystemModifiedAt) { }
        }
    }
}

query 50120 PurchaseAPI
{
    Caption = 'PL API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'purchaseItem';
    EntitySetName = 'purchaseItems';
    QueryType = API;
    elements
    {
        dataitem(Item; 122)
        {
            column(sysID; SystemId) { }
            column(docDate; "Document Date") { }
            column(docNum; "No.") { }
            column(postDate; "Posting Date") { }
            column(vendor; "Buy-from Vendor No.") { }
            column(vendorInv; "Vendor Invoice No.") { }
            column(gross; "Amount Including VAT") { }
            column(onHold; "On Hold") { }
            column(lmd; SystemModifiedAt) { }
        }
    }
}

query 50121 CreditMemoAPI
{
    Caption = 'PL API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'creditItem';
    EntitySetName = 'creditItems';
    QueryType = API;
    elements
    {
        dataitem(Item; 124)
        {
            column(sysID; SystemId) { }
            column(docDate; "Document Date") { }
            column(docNum; "No.") { }
            column(postDate; "Posting Date") { }
            column(vendor; "Buy-from Vendor No.") { }
            column(vendorInv; "Vendor Cr. Memo No.") { }
            column(gross; "Amount Including VAT") { }
            column(onHold; "On Hold") { }
            column(lmd; SystemModifiedAt) { }
        }
    }
}


query 50101 GeneralLedgerItemAPI
{
    Caption = 'GL API';
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'generalLedgerItem';
    EntitySetName = 'generalLedgerItems';
    QueryType = API;
    elements
    {
        dataitem(ledgerItem; 17)
        {
            column(sysID; SystemId) { }
            column(entNo; "Entry No.") { }
            column(pDate; "Posting Date") { }
            column(dDate; "Document Date") { }
            column(docNo; "Document No.") { }
            column(docTyp; "Document Type") { }
            column(sCode; "Source Code") { }
            column(accNo; "G/L Account No.") { }
            column(desc; Description) { }
            column(amnt; Amount) { }
            column(acAmnt; "Additional-Currency Amount") { }
            column(LMD; "Last Modified DateTime") { }
            column(qty; Quantity) { }
            column(dsID; "Dimension Set ID") { }
        }
    }
}
page 50111 PostIMINV
{
    Caption = 'IMINV';
    ApplicationArea = All;
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'postIMINV';
    EntitySetName = 'postIMINVs';
    DelayedInsert = true;
    PageType = API;
    SourceTable = "Gen. Journal Line";
    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(documentType; Rec."Document Type")
                {
                    Caption = 'Document Type';
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(balAccountType; Rec."Bal. Account Type")
                {
                    Caption = 'Bal. Account Type';
                }
                field(balAccountNo; Rec."Bal. Account No.")
                {
                    Caption = 'Bal. Account No.';
                }
                field(El4; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'El4';
                }
                field(El5; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'El5';
                }
                field(docDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                }
            }
        }
    }
}
page 50112 postIDEP
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'idep';
    DelayedInsert = true;
    EntityName = 'postIDEP';
    EntitySetName = 'postIDEPs';
    PageType = API;
    SourceTable = "Gen. Journal Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemID; Rec.SystemId) { }
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(docDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                }
            }
        }
    }
}
page 50114 postIFREV
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'postIFREV';
    DelayedInsert = true;
    EntityName = 'postIFREV';
    EntitySetName = 'postIFREVs';
    PageType = API;
    SourceTable = "Gen. Journal Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemID; rec.SystemId)
                {
                    Caption = 'systemID';
                }
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                }
                field(genPostingType; Rec."Gen. Posting Type")
                {
                    Caption = 'Gen. Posting Type';
                }
                field(balAccountType; Rec."Bal. Account Type")
                {
                    Caption = 'Bal. Account Type';
                }
                field(balAccountNo; Rec."Bal. Account No.")
                {
                    Caption = 'Bal. Account No.';
                }
                field(El4; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'El4';
                }
                field(El5; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'El5';
                }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                }
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group")
                {
                    Caption = 'VAT Prod. Posting Group';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(vatAmount; Rec."VAT Amount")
                {
                    Caption = 'VAT Amount';
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(vatReportingDate; Rec."VAT Reporting Date")
                {
                    Caption = 'VAT Date';
                }
                field(docDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                }
            }
        }
    }
}

page 50113 postIHSTAT
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'postIHSTAT';
    DelayedInsert = true;
    EntityName = 'postIHSTAT';
    EntitySetName = 'postIHSTATs';
    PageType = API;
    SourceTable = "Statistical Acc. Journal Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal batch name';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(statisticalAccountNo; Rec."Statistical Account No.")
                {
                    Caption = 'Statistical Account No.';
                }
                field(El4; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'El4';
                }
                field(El5; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'El5';
                }

                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(systemID; Rec.SystemId) { }
            }
        }
    }
}

page 50101 bankState
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'bankState';
    DelayedInsert = true;
    EntityName = 'bankState';
    EntitySetName = 'bankStates';
    PageType = API;
    SourceTable = "Bank Account Statement";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(bankAccountNo; Rec."Bank Account No.")
                {
                    Caption = 'Bank Account No.';
                }
                field(statementNo; Rec."Statement No.")
                {
                    Caption = 'Statement No.';
                }
                field(statementDate; Rec."Statement Date")
                {
                    Caption = 'Statement Date';
                }
                field(statementEndingBalance; Rec."Statement Ending Balance")
                {
                    Caption = 'Statement Ending Balance';
                }
            }
        }
    }
}

page 50102 bankStateLine
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'bankStateLine';
    DelayedInsert = true;
    EntityName = 'bankStateLine';
    EntitySetName = 'bankStateLines';
    PageType = API;
    SourceTable = "Bank Account Statement Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(bankAccountNo; Rec."Bank Account No.")
                {
                    Caption = 'Bank Account No.';
                }
                field(statementNo; Rec."Statement No.")
                {
                    Caption = 'Statement No.';
                }
                field(statementLineNo; Rec."Statement Line No.")
                {
                    Caption = 'Statement Line No.';
                }
                field(transactionDate; Rec."Transaction Date")
                {
                    Caption = 'Transaction Date';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(statementAmount; Rec."Statement Amount")
                {
                    Caption = 'Statement Amount';
                }
            }
        }
    }
}

page 50115 statBatches
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'statBatches';
    DelayedInsert = true;
    EntityName = 'statBatch';
    EntitySetName = 'statBatches';
    PageType = API;
    SourceTable = "Statistical Acc. Journal Batch";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(id; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
            }
        }
    }
}
page 50116 journalLines
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'journalLines';
    DelayedInsert = true;
    EntityName = 'journalLine';
    EntitySetName = 'journalLines';
    PageType = API;
    SourceTable = "Gen. Journal Line";
    ODataKeyFields = SystemId;

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                }
                field(systemId; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
            }
        }
    }
}

codeunit 50116 miscProcedures
{
    [ServiceEnabled]
    procedure postStatJournals(): Text
    var
        StatisticalAccJournalLine: Record "Statistical Acc. Journal Line";
        StatBatchPost: Codeunit "Stat. Acc. Post. Batch";
    begin
        StatisticalAccJournalLine.SetRange("Journal Batch Name", 'IHSTAT');
        if StatisticalAccJournalLine.IsEmpty() then
            exit('Journal Lines Not Found');
        if StatisticalAccJournalLine.FindSet() = false then
            exit('Failed to load Lines');
        if StatBatchPost.Run(StatisticalAccJournalLine) = false then
            exit('Post Batch Failed')
        else
            exit('Post Batch Succeeded');
    end;
}

query 50117 PeriodAPI
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'period';
    EntitySetName = 'periods';
    QueryType = API;

    elements
    {
        dataitem(accountingPeriod; "Accounting Period")
        {
            column(sysID; SystemId)
            {
            }
            column(name; Name)
            {
            }
            column(startDate; "Starting Date")
            {
            }
            column(lmd; SystemModifiedAt)
            {
            }
        }
    }
}

query 50118 budgetItemAPI
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'budgetItem';
    EntitySetName = 'budgetItems';
    QueryType = API;

    elements
    {
        dataitem(gLBudgetEntry; "G/L Budget Entry")
        {
            column(sysId; SystemId)
            {
            }
            column(entNo; "Entry No.")
            {
            }
            column("date"; "Date")
            {
            }
            column(accNo; "G/L Account No.")
            {
            }
            column(amnt; Amount)
            {
            }
            column(lmd; SystemModifiedAt)
            {
            }
            column(bName; "Budget Name")
            {
            }
            column(dsID; "Dimension Set ID")
            {
            }
        }
    }
}

page 50119 statAccountAPI
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'statAccountAPI';
    DelayedInsert = true;
    EntityName = 'statAccount';
    EntitySetName = 'statAccounts';
    PageType = API;
    SourceTable = "Statistical Account";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(accNo; Rec."No.")
                {
                    Caption = 'No.';
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(accID; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(lmd; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
            }
        }
    }
}

page 50120 budget
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'budget';
    DelayedInsert = true;
    EntityName = 'budget';
    EntitySetName = 'budgets';
    PageType = API;
    SourceTable = "G/L Budget Name";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(sysID; Rec.SystemId)
                {
                    Caption = 'SystemId';
                }
                field(name; Rec.Name)
                {
                    Caption = 'Name';
                }
                field(desc; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(lmd; Rec.SystemModifiedAt)
                {
                    Caption = 'SystemModifiedAt';
                }
            }
        }
    }
}

codeunit 50126 "Purchase Line Handler"
{
    [EventSubscriber(ObjectType::Table, Database::"Purchase Line", 'OnAfterValidateEvent', 'Description', true, true)]
    local procedure OnLineInsert(var Rec: Record "Purchase Line")
    var
        DimMgt: Codeunit DimensionManagement;
        DimSetEntry: Record "Dimension Set Entry";
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        GLSetup: Record "General Ledger Setup";
        DimSetID: Integer;
    begin
        // Get global dimension codes from GL Setup
        GLSetup.Get();

        // Load all existing dimensions from the current Dimension Set ID
        // This includes dimensions 3-8 that were set via the API
        if Rec."Dimension Set ID" <> 0 then begin
            DimSetEntry.SetRange("Dimension Set ID", Rec."Dimension Set ID");
            if DimSetEntry.FindSet() then
                repeat
                    TempDimSetEntry := DimSetEntry;
                    TempDimSetEntry.Insert();
                until DimSetEntry.Next() = 0;
        end;

        // Ensure shortcut dimensions 1-2 are in the set
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Global Dimension 1 Code", Rec."Shortcut Dimension 1 Code");
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Global Dimension 2 Code", Rec."Shortcut Dimension 2 Code");

        // Ensure shortcut dimensions 3-8 are in the set (if configured)
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Shortcut Dimension 3 Code", GetDimensionValue(Rec."Dimension Set ID", GLSetup."Shortcut Dimension 3 Code"));
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Shortcut Dimension 4 Code", GetDimensionValue(Rec."Dimension Set ID", GLSetup."Shortcut Dimension 4 Code"));
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Shortcut Dimension 5 Code", GetDimensionValue(Rec."Dimension Set ID", GLSetup."Shortcut Dimension 5 Code"));
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Shortcut Dimension 6 Code", GetDimensionValue(Rec."Dimension Set ID", GLSetup."Shortcut Dimension 6 Code"));
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Shortcut Dimension 7 Code", GetDimensionValue(Rec."Dimension Set ID", GLSetup."Shortcut Dimension 7 Code"));
        UpdateDimensionInSet(TempDimSetEntry, GLSetup."Shortcut Dimension 8 Code", GetDimensionValue(Rec."Dimension Set ID", GLSetup."Shortcut Dimension 8 Code"));

        // Get or create the dimension set ID
        DimSetID := DimMgt.GetDimensionSetID(TempDimSetEntry);
        if DimSetID <> Rec."Dimension Set ID" then begin
            Rec."Dimension Set ID" := DimSetID;
            DimMgt.UpdateGlobalDimFromDimSetID(Rec."Dimension Set ID",
                Rec."Shortcut Dimension 1 Code", Rec."Shortcut Dimension 2 Code");
        end;
    end;

    local procedure GetDimensionValue(DimSetID: Integer; DimensionCode: Code[20]): Code[20]
    var
        DimSetEntry: Record "Dimension Set Entry";
    begin
        if (DimensionCode = '') or (DimSetID = 0) then
            exit('');

        DimSetEntry.SetRange("Dimension Set ID", DimSetID);
        DimSetEntry.SetRange("Dimension Code", DimensionCode);
        if DimSetEntry.FindFirst() then
            exit(DimSetEntry."Dimension Value Code");
        exit('');
    end;

    local procedure UpdateDimensionInSet(var TempDimSetEntry: Record "Dimension Set Entry" temporary; DimCode: Code[20]; DimValueCode: Code[20])
    begin
        if DimCode = '' then
            exit;

        // Try to find existing entry
        TempDimSetEntry.SetRange("Dimension Code", DimCode);
        if TempDimSetEntry.FindFirst() then begin
            if DimValueCode = '' then
                TempDimSetEntry.Delete()
            else if TempDimSetEntry."Dimension Value Code" <> DimValueCode then begin
                TempDimSetEntry."Dimension Value Code" := DimValueCode;
                TempDimSetEntry.Modify();
            end;
        end else if DimValueCode <> '' then begin
            TempDimSetEntry.Init();
            TempDimSetEntry."Dimension Code" := DimCode;
            TempDimSetEntry."Dimension Value Code" := DimValueCode;
            TempDimSetEntry."Dimension Set ID" := 0;
            TempDimSetEntry.Insert();
        end;
        TempDimSetEntry.SetRange("Dimension Code");
    end;
}

codeunit 50127 "Purchase Post"
{
    procedure PostBySystemId(SystemId: Guid): Text
    var
        PH: Record "Purchase Header";
        Posted: Record "Purch. Inv. Header";
        PPost: Codeunit "Purch.-Post";
    begin
        if not PH.GetBySystemId(SystemId) then
            Error('Purchase header not found.');

        PPost.Run(PH);

        Posted.Reset();
        Posted.SetRange("Pre-Assigned No.", PH."No.");
        if Posted.FindLast() then
            exit(Posted."No.");
        exit('');
    end;
}

permissionset 50128 "Purchase API"
{
    Assignable = true;
    Permissions = page "Purchase Invoice API" = X,
                 page "Purch Inv Line API" = X,
                 codeunit "Purchase Line Handler" = X,
                 codeunit "Purchase Post" = X,
                 tabledata "Purchase Header" = RIMD,
                 tabledata "Purchase Line" = RIMD,
                 tabledata "Purch. Inv. Header" = R,
                 tabledata "Dimension Set Entry" = RIMD,
                 tabledata "General Ledger Setup" = R;
}

page 50140 "PI OnHold Update"
{
    PageType = API;
    APIPublisher = 'EHL';
    APIGroup = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'purchaseOnHold';
    EntitySetName = 'purchaseOnHolds';
    SourceTable = Microsoft.Purchases.History."Purch. Inv. Header";
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(systemID; Rec.SystemId) { }
                field(onHold; Rec."On Hold") { }
            }
        }
    }
}
page 50129 "Purchase Invoice API"
{
    PageType = API;
    APIPublisher = 'EHL';
    APIGroup = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'purchaseInvoice';
    EntitySetName = 'purchaseInvoices';
    SourceTable = "Purchase Header";
    //SourceTableView = WHERE("Document Type" = CONST(Invoice));
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(systemID; Rec.SystemId) { }
                field(docType; Rec."Document Type") { }
                field(vendorNo; Rec."Buy-from Vendor No.") { }
                field(vendorInvNo; Rec."Vendor Invoice No.") { }
                field(vendorCrNo; Rec."Vendor Cr. Memo No.") { }
                field(gross; Rec."Amount Including VAT") { Editable = false; }
                field(externalDocumentNo; Rec."Vendor Order No.") { }
                field(invoiceNumber; Rec."No.") { Editable = false; }
                field(postingNumber; rec."Posting No.") { }
                field(postingDate; Rec."Posting Date") { }
                field(dueDate; Rec."Due Date") { }
                field(currencyCode; Rec."Currency Code") { }
                field(docDate; Rec."Document Date") { }
            }

            part(purchaseInvoiceLines; "Purch Inv Line API")
            {
                SubPageLink = "Document Type" = field("Document Type"),
                              "Document No." = field("No.");
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(Post)
            {
                Caption = 'Post';

                trigger OnAction()
                begin
                    PostInvoice();
                end;
            }
        }
    }

    [ServiceEnabled]
    procedure PostInvoice(): Text
    var
        PostHandler: Codeunit "Purchase Post";
    begin
        exit(PostHandler.PostBySystemId(Rec.SystemId));
    end;

    [ServiceEnabled]
    procedure PostBatch(vendorNo: Code[20]): Text
    var
        PurchHeader: Record "Purchase Header";
        PostHandler: Codeunit "Purchase Post";
        ResultText: Text;
        SuccessCount: Integer;
        ErrorCount: Integer;
    begin
        PurchHeader.SetRange("Document Type", PurchHeader."Document Type"::Invoice);
        // If a vendor number is provided, filter by it to limit the scope of the batch post
        if vendorNo <> '' then
            PurchHeader.SetRange("Buy-from Vendor No.", vendorNo);

        if PurchHeader.FindSet() then
            repeat
                if PostHandler.PostBySystemId(PurchHeader.SystemId) <> '' then
                    SuccessCount += 1
                else
                    ErrorCount += 1;
            until PurchHeader.Next() = 0;

        exit(StrSubstNo('Posted: %1, Errors: %2', SuccessCount, ErrorCount));
    end;

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        //Rec."Document Type" := Rec."Document Type"::Invoice; Removed 20260309 Incorrect assignment
        // Capture the document date from API
        Rec."On Hold" := 'STM';
        if Rec."Document Date" <> 0D then
            Rec."API Document Date" := Rec."Document Date";
        exit(true);
    end;

    trigger OnModifyRecord(): Boolean
    begin
        // Capture the document date from API
        if Rec."Document Date" <> 0D then
            Rec."API Document Date" := Rec."Document Date";
        exit(true);
    end;

    trigger OnAfterGetRecord()
    var
        PurchHeader: Record "Purchase Header";
    begin
        // Restore the correct document date
        if Rec."API Document Date" <> 0D then begin
            if Rec."Document Date" <> Rec."API Document Date" then begin
                if PurchHeader.Get(Rec."Document Type", Rec."No.") then begin
                    PurchHeader."Document Date" := Rec."API Document Date";
                    PurchHeader.Modify(false);
                    Rec."Document Date" := PurchHeader."Document Date";
                end;
            end;
        end;
    end;


}

tableextension 50100 "Purchase Header Ext" extends "Purchase Header"
{
    fields
    {
        field(50100; "API Document Date"; Date)
        {
            Caption = 'API Document Date';
            DataClassification = CustomerContent;
        }
    }
}

page 50130 "Purch Inv Line API"
{
    PageType = API;
    APIPublisher = 'EHL';
    APIGroup = 'EHL';
    APIVersion = 'v2.0';
    EntityName = 'purchaseInvoiceLine';
    EntitySetName = 'purchaseInvoiceLines';
    SourceTable = "Purchase Line";
    //SourceTableView = WHERE("Document Type" = CONST(Invoice));
    DelayedInsert = true;
    ODataKeyFields = SystemId;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(id; Rec.SystemId) { }
                field(documentNo; Rec."Document No.") { Editable = false; }
                field(lineNo; Rec."Line No.") { }
                field(lineType; Rec.Type) { }
                field(accountNo; Rec."No.") { }
                field(description; Rec.Description) { }
                field(quantity; Rec.Quantity) { }
                field(directUnitCost; Rec."Direct Unit Cost") { }
                field(lineAmount; Rec."Line Amount") { }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group") { }
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group") { }
                field(vatPercent; Rec."VAT %") { Editable = false; }
                field(vatAmount; VATAmount)
                {
                    Caption = 'VAT Amount';
                    trigger OnValidate()
                    begin
                        SetUserVAT(VATAmount);
                        Rec."VAT Difference" := VATAmount - (Rec."VAT Base Amount" * Rec."VAT %") / 100;
                    end;
                }
                field(amountIncludingVAT; Rec."Amount Including VAT") { Editable = false; }

                // Shortcut Dimensions 1–2
                field(shortcutDim1; Rec."Shortcut Dimension 1 Code") { }
                field(shortcutDim2; Rec."Shortcut Dimension 2 Code") { }

                // Shortcut Dimensions 3–8
                field(shortcutDim3; ShortcutDim3)
                {
                    Caption = 'Shortcut Dimension 3';

                    trigger OnValidate()
                    begin
                        SetDimension(3, ShortcutDim3);
                    end;
                }
                field(shortcutDim4; ShortcutDim4)
                {
                    Caption = 'Shortcut Dimension 4';

                    trigger OnValidate()
                    begin
                        SetDimension(4, ShortcutDim4);
                    end;
                }
                field(shortcutDim5; ShortcutDim5)
                {
                    Caption = 'Shortcut Dimension 5';

                    trigger OnValidate()
                    begin
                        SetDimension(5, ShortcutDim5);
                    end;
                }
                field(shortcutDim6; ShortcutDim6)
                {
                    Caption = 'Shortcut Dimension 6';

                    trigger OnValidate()
                    begin
                        SetDimension(6, ShortcutDim6);
                    end;
                }
                field(shortcutDim7; ShortcutDim7)
                {
                    Caption = 'Shortcut Dimension 7';

                    trigger OnValidate()
                    begin
                        SetDimension(7, ShortcutDim7);
                    end;
                }
                field(shortcutDim8; ShortcutDim8)
                {
                    Caption = 'Shortcut Dimension 8';

                    trigger OnValidate()
                    begin
                        SetDimension(8, ShortcutDim8);
                    end;
                }
            }
        }
    }

    trigger OnAfterGetRecord()
    begin
        LoadDimensions();
        LoadVATAmount();
    end;
    /*
    trigger OnNewRecord(BelowxRec: Boolean)
    begin
        Rec."Document Type" := Rec."Document Type"::Invoice;
    end;
    */

    trigger OnInsertRecord(BelowxRec: Boolean): Boolean
    begin
        if Rec."Document No." = '' then
            Rec."Document No." := GetDocumentNoFromFilter();

        if Rec."Line No." = 0 then
            Rec."Line No." := GetNextLineNo();

        if Rec."Gen. Prod. Posting Group" = '' then
            Rec."Gen. Prod. Posting Group" := 'MISC';

        exit(true);
    end;

    var
        ShortcutDim3: Code[20];
        ShortcutDim4: Code[20];
        ShortcutDim5: Code[20];
        ShortcutDim6: Code[20];
        ShortcutDim7: Code[20];
        ShortcutDim8: Code[20];
        VATAmount: Decimal;

    local procedure LoadDimensions()
    var
        DimSetEntry: Record "Dimension Set Entry";
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        ShortcutDim3 := GetDimensionValue(GeneralLedgerSetup."Shortcut Dimension 3 Code");
        ShortcutDim4 := GetDimensionValue(GeneralLedgerSetup."Shortcut Dimension 4 Code");
        ShortcutDim5 := GetDimensionValue(GeneralLedgerSetup."Shortcut Dimension 5 Code");
        ShortcutDim6 := GetDimensionValue(GeneralLedgerSetup."Shortcut Dimension 6 Code");
        ShortcutDim7 := GetDimensionValue(GeneralLedgerSetup."Shortcut Dimension 7 Code");
        ShortcutDim8 := GetDimensionValue(GeneralLedgerSetup."Shortcut Dimension 8 Code");
    end;

    local procedure GetDimensionValue(DimensionCode: Code[20]): Code[20]
    var
        DimSetEntry: Record "Dimension Set Entry";
    begin
        if DimensionCode = '' then
            exit('');

        DimSetEntry.SetRange("Dimension Set ID", Rec."Dimension Set ID");
        DimSetEntry.SetRange("Dimension Code", DimensionCode);
        if DimSetEntry.FindFirst() then
            exit(DimSetEntry."Dimension Value Code");
        exit('');
    end;

    local procedure SetDimension(DimIndex: Integer; DimValue: Code[20])
    var
        DimCode: Code[20];
    begin
        DimCode := GetShortcutDimensionCode(DimIndex);
        if DimCode <> '' then
            UpdateDimensionSetID(DimCode, DimValue);
    end;

    local procedure GetShortcutDimensionCode(DimIndex: Integer): Code[20]
    var
        GeneralLedgerSetup: Record "General Ledger Setup";
    begin
        GeneralLedgerSetup.Get();
        case DimIndex of
            3:
                exit(GeneralLedgerSetup."Shortcut Dimension 3 Code");
            4:
                exit(GeneralLedgerSetup."Shortcut Dimension 4 Code");
            5:
                exit(GeneralLedgerSetup."Shortcut Dimension 5 Code");
            6:
                exit(GeneralLedgerSetup."Shortcut Dimension 6 Code");
            7:
                exit(GeneralLedgerSetup."Shortcut Dimension 7 Code");
            8:
                exit(GeneralLedgerSetup."Shortcut Dimension 8 Code");
        end;
    end;

    local procedure UpdateDimensionSetID(DimCode: Code[20]; DimValue: Code[20])
    var
        DimSetEntry: Record "Dimension Set Entry";
        TempDimSetEntry: Record "Dimension Set Entry" temporary;
        DimMgt: Codeunit DimensionManagement;
        NewDimSetID: Integer;
    begin
        // Load existing dimension set entries into temp table
        DimSetEntry.SetRange("Dimension Set ID", Rec."Dimension Set ID");
        if DimSetEntry.FindSet() then
            repeat
                TempDimSetEntry := DimSetEntry;
                TempDimSetEntry.Insert();
            until DimSetEntry.Next() = 0;

        // Update or insert the new dimension value
        if TempDimSetEntry.Get(Rec."Dimension Set ID", DimCode) then begin
            if DimValue = '' then
                TempDimSetEntry.Delete()
            else begin
                TempDimSetEntry."Dimension Value Code" := DimValue;
                TempDimSetEntry.Modify();
            end;
        end else
            if DimValue <> '' then begin
                TempDimSetEntry.Init();
                TempDimSetEntry."Dimension Set ID" := Rec."Dimension Set ID";
                TempDimSetEntry."Dimension Code" := DimCode;
                TempDimSetEntry."Dimension Value Code" := DimValue;
                TempDimSetEntry.Insert();
            end;

        // Get or create the dimension set ID
        NewDimSetID := DimMgt.GetDimensionSetID(TempDimSetEntry);
        if NewDimSetID <> Rec."Dimension Set ID" then begin
            Rec."Dimension Set ID" := NewDimSetID;
            Rec.Modify(true);
        end;
    end;

    local procedure LoadVATAmount()
    begin
        VATAmount := Rec."Amount Including VAT" - Rec."Line Amount";
    end;

    local procedure SetUserVAT(UserVATAmount: Decimal)
    begin
        // Set Amount Including VAT from user-provided VAT for new records
        Rec."Amount Including VAT" := Rec."Line Amount" + UserVATAmount;
        VATAmount := UserVATAmount;
    End;

    local procedure GetDocumentNoFromFilter(): Code[20]
    var
        DocumentNoFilter: Text;
    begin
        DocumentNoFilter := Rec.GetFilter("Document No.");
        if DocumentNoFilter <> '' then
            exit(CopyStr(DocumentNoFilter, 1, 20));
        exit('');
    end;

    local procedure GetNextLineNo(): Integer
    var
        PurchaseLine: Record "Purchase Line";
    begin
        PurchaseLine.SetRange("Document Type", Rec."Document Type");
        PurchaseLine.SetRange("Document No.", Rec."Document No.");
        if PurchaseLine.FindLast() then
            exit(PurchaseLine."Line No." + 10000)
        else
            exit(10000);
    end;
}

page 50131 postIAACC
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'idep';
    DelayedInsert = true;
    EntityName = 'postIAACC';
    EntitySetName = 'postIAACCs';
    PageType = API;
    SourceTable = "Gen. Journal Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemID; Rec.SystemId) { }
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                }
                field(El4; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'El4';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(docDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                }
            }
        }
    }
}

page 50132 postIAINT
{
    APIGroup = 'EHL';
    APIPublisher = 'EHL';
    APIVersion = 'v2.0';
    ApplicationArea = All;
    Caption = 'postIFREV';
    DelayedInsert = true;
    EntityName = 'postIAINT';
    EntitySetName = 'postIAINTs';
    PageType = API;
    SourceTable = "Gen. Journal Line";

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                field(systemID; rec.SystemId)
                {
                    Caption = 'systemID';
                }
                field(journalTemplateName; Rec."Journal Template Name")
                {
                    Caption = 'Journal Template Name';
                }
                field(journalBatchName; Rec."Journal Batch Name")
                {
                    Caption = 'Journal Batch Name';
                }
                field(lineNo; Rec."Line No.")
                {
                    Caption = 'Line No.';
                }
                field(docTyp; Rec."Document Type") { }
                field(documentNo; Rec."Document No.")
                {
                    Caption = 'Document No.';
                }
                field(extDocumentNo; Rec."External Document No.") { }
                field(accountType; Rec."Account Type")
                {
                    Caption = 'Account Type';
                }
                field(accountNo; Rec."Account No.")
                {
                    Caption = 'Account No.';
                }
                field(genPostingType; Rec."Gen. Posting Type")
                {
                    Caption = 'Gen. Posting Type';
                }
                field(balAccountType; Rec."Bal. Account Type")
                {
                    Caption = 'Bal. Account Type';
                }
                field(balAccountNo; Rec."Bal. Account No.")
                {
                    Caption = 'Bal. Account No.';
                }
                field(El4; Rec."Shortcut Dimension 1 Code")
                {
                    Caption = 'El4';
                }
                field(El5; Rec."Shortcut Dimension 2 Code")
                {
                    Caption = 'El5';
                }
                field(vatBusPostingGroup; Rec."VAT Bus. Posting Group")
                {
                    Caption = 'VAT Bus. Posting Group';
                }
                field(vatProdPostingGroup; Rec."VAT Prod. Posting Group")
                {
                    Caption = 'VAT Prod. Posting Group';
                }
                field(description; Rec.Description)
                {
                    Caption = 'Description';
                }
                field(amount; Rec.Amount)
                {
                    Caption = 'Amount';
                }
                field(vatAmount; Rec."VAT Amount")
                {
                    Caption = 'VAT Amount';
                }
                field(postingDate; Rec."Posting Date")
                {
                    Caption = 'Posting Date';
                }
                field(vatReportingDate; Rec."VAT Reporting Date")
                {
                    Caption = 'VAT Date';
                }
                field(docDate; Rec."Document Date")
                {
                    Caption = 'Document Date';
                }
            }
        }
    }
}

tableextension 50101 "Purch. Header Posting No. Ext" extends "Purchase Header"
{
    fields
    {
        modify("No.")
        {
            trigger OnAfterValidate()
            begin
                // Default Posting No. to the document No. when the field
                // is first set (or changed to a new value) and no Posting
                // No. has been entered yet.
                if Rec."Posting No." = '' then
                    Rec."Posting No." := Rec."No.";
            end;
        }
    }
}

page 50121 "Custom Draft Purch Inv API"
{
    // -- API routing properties --
    // These four properties define the URL path segment:
    //   /api/venturesystems/custom/v1.0/draftPurchaseInvoices
    APIGroup = 'EHL';               // URL segment: .../custom/...
    APIPublisher = 'EHL';    // URL segment: .../venturesystems/...
    APIVersion = 'v2.0';               // URL segment: .../v1.0/...
    EntityName = 'draftPurchaseInvoice';      // Singular name (used in metadata)
    EntitySetName = 'draftPurchaseInvoices';  // Plural name (used in URL)

    PageType = API;   // Marks this as an API page (no UI, REST only)

    // -- Source table --
    // We read from "Purchase Header" but ONLY rows where
    // Document Type = Invoice. This excludes Purchase Orders,
    // Purchase Credit Memos, etc.
    SourceTable = "Purchase Header";
    SourceTableView = where("Document Type" = const(Invoice));

    DelayedInsert = true;       // Standard for API pages
    ODataKeyFields = SystemId;  // Use the GUID as the OData key

    // -- Access control --
    // We only want to allow PATCH (update). No creating or deleting.
    Extensible = false;
    InsertAllowed = false;   // Cannot create invoices via this API
    DeleteAllowed = false;   // Cannot delete invoices via this API
    ModifyAllowed = true;    // CAN update fields on existing invoices

    layout
    {
        area(Content)
        {
            repeater(General)
            {
                // ---- READ-ONLY FIELDS ----
                // These fields identify the invoice but cannot be changed
                // via PATCH. They are returned in GET responses for reference.

                field(systemId; Rec.SystemId)
                {
                    // The unique GUID for this record. Use this as the
                    // key in the URL when sending a PATCH request:
                    //   PATCH .../draftPurchaseInvoices(<this value>)
                    Caption = 'System Id';
                    Editable = false;
                }
                field(number; Rec."No.")
                {
                    // The Purchase Invoice document number (e.g. "PI-001234").
                    // Read-only — the number is assigned by BC number series.
                    Caption = 'No.';
                    Editable = false;
                }
                field(buyFromVendorNo; Rec."Buy-from Vendor No.")
                {
                    // The vendor code on the invoice. Read-only here.
                    Caption = 'Buy-from Vendor No.';
                    Editable = false;
                }
                field(buyFromVendorName; Rec."Buy-from Vendor Name")
                {
                    // The vendor name (auto-populated from vendor card).
                    Caption = 'Buy-from Vendor Name';
                    Editable = false;
                }

                // ---- EDITABLE FIELDS ----
                // These fields CAN be updated via a PATCH request.
                // Include only the fields you want to change in the
                // JSON body — you do not need to send all of them.

                field(postingNo; Rec."Posting No.")
                {
                    // The number that will be assigned to the Posted
                    // Purchase Invoice when this document is posted.
                    // Normally BC auto-assigns this from a number series,
                    // but you can override it here before posting.
                    //
                    // THIS IS THE KEY FIELD Mike asked about — setting
                    // this allows you to control the final posted
                    // document number.
                    Caption = 'Posting No.';
                }
                field(postingDescription; Rec."Posting Description")
                {
                    // Free-text description that will appear on ledger
                    // entries when the invoice is posted.
                    Caption = 'Posting Description';
                }
                field(vendorInvoiceNo; Rec."Vendor Invoice No.")
                {
                    // The vendor's own invoice reference number.
                    Caption = 'Vendor Invoice No.';
                }
                field(postingDate; Rec."Posting Date")
                {
                    // The date the invoice will be posted on.
                    Caption = 'Posting Date';
                }
                field(documentDate; Rec."Document Date")
                {
                    // The date shown on the vendor's invoice document.
                    Caption = 'Document Date';
                }
                field(dueDate; Rec."Due Date")
                {
                    // Payment due date for this invoice.
                    Caption = 'Due Date';
                }

                // ---- AUDIT FIELD ----
                field(lastModifiedDateTime; Rec.SystemModifiedAt)
                {
                    // Timestamp of the last modification. Useful for
                    // change tracking / delta sync scenarios.
                    Caption = 'Last Modified Date Time';
                    Editable = false;
                }
            }
        }
    }
}

pageextension 50103 "Purch. Inv. List Posting Ext" extends "Purchase Invoices"
{
    layout
    {
        // Add Posting No. column after the existing No. column so it
        // sits near the document number for easy comparison.
        addafter("No.")
        {
            field("Posting No."; Rec."Posting No.")
            {
                ApplicationArea = All;
                Caption = 'Posting No.';
                ToolTip = 'Specifies the number that will be assigned to the posted Purchase Invoice when this document is posted.';
                Editable = true;
            }
        }
    }
}

pageextension 50102 "Purch. Invoice Posting No. Ext" extends "Purchase Invoice"
{
    layout
    {
        // Add the Posting No. field after the Buy-from Vendor Name
        // on the General FastTab, so it is visible at a glance.
        addafter("Buy-from Vendor Name")
        {
            field("Posting No."; Rec."Posting No.")
            {
                ApplicationArea = All;
                Caption = 'Posting No.';
                ToolTip = 'Specifies the number that will be assigned to the posted Purchase Invoice when this document is posted. Leave blank to let BC assign the next number from the number series automatically.';
                Editable = true;
            }
        }
    }
}

pageextension 50104 PageExtension50000 extends Microsoft.Purchases.Document."Purch. Invoice Subform"
{
    layout
    {
        moveafter("Quantity"; "VAT Prod. Posting Group")
        modify("VAT Prod. Posting Group")
        {
            Visible = true;
        }
        addafter("Line Amount")
        {
            field("Amount Including VAT16722"; Rec."Amount Including VAT")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
        modify("Qty. Assigned")
        {
            Visible = false;
        }
        modify("Qty. to Assign")
        {
            Visible = false;
        }
        modify("Unit of Measure Code")
        {
            Visible = false;
        }
        modify("Location Code")
        {
            Visible = false;
        }
        modify("Tax Area Code")
        {
            Visible = false;
        }
        modify("Tax Group Code")
        {
            Visible = false;
        }
        modify("Line Discount %")
        {
            Visible = false;
        }
    }
}

PageExtension 50105 PageExtension50105 extends Microsoft.Purchases.History."Posted Purchase Invoice"
{
    layout
    {
        addafter("Posting Date")
        {
            field("On Hold30564"; Rec."On Hold")
            {
                ApplicationArea = All;
                Editable = false;
            }
        }
    }
}