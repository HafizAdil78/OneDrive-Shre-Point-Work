page 50101 OneDrive_DSS
{
    Caption = 'OneDrive';
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = OneDrive;
    CardPageId = OneDrive;
    Editable = false;

    layout
    {
        area(Content)
        {

            repeater(" ")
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
    }

    actions
    {
    }
    var
        myInt: Integer;
}