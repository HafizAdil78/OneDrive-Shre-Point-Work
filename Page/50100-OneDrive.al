page 50100 OneDrive
{
    PageType = Card;
    ApplicationArea = All;
    UsageCategory = Administration;
    SourceTable = OneDrive;

    layout
    {
        area(Content)
        {

            group(GroupName)
            {
                field("CLient ID"; Rec."CLient ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLient ID field.', Comment = '%';
                }
                field("Tenant ID"; Rec."Tenant ID")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Tenant ID field.', Comment = '%';
                }
                field("CLient Secret"; Rec."CLient Secret")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the CLient Secret field.', Comment = '%';
                }
                field(Scope; Rec.Scope)
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Scope field.', Comment = '%';
                }
                field("Access Token"; Rec."Access Token")
                {
                    ApplicationArea = All;
                    ToolTip = 'Specifies the value of the Access Token field.', Comment = '%';
                }
                field("OneDrive URL"; Rec."OneDrive URL")
                {
                    ApplicationArea = ALL;
                    ToolTip = 'Specifies the value of the OneDrive URL field.', Comment = '%';
                }
            }
        }
        area(FactBoxes)
        {
            part("Attached Documents List"; "Doc. Attachment List Factbox")
            {
                ApplicationArea = All;
                Caption = 'Documents';
                UpdatePropagation = Both;
                SubPageLink = "Table ID" = const(Database::OneDrive),
                              "No." = field(No);
            }
        }
    }

    actions
    {
        area(Processing)
        {
            action(UploadFileToOneDrive)
            {
                Caption = 'Upload File to OneDrive';
                ApplicationArea = All;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;
                Image = GetActionMessages;

                trigger OnAction()
                var
                    OneDriveHandler: Codeunit OneDriveHandler1;
                    DocAttach: Record "Document Attachment";
                begin
                    DocAttach.Reset();
                    if DocAttach.FindFirst() then
                        OneDriveHandler.UploadFilesToOneDrive(DocAttach, Rec);
                end;
            }
        }
    }
    var
        myInt: Integer;
}