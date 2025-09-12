codeunit 50101 EventSubscriber
{
    trigger OnRun()
    begin

    end;

    [EventSubscriber(ObjectType::Codeunit, Codeunit::"Document Attachment Mgmt", OnAfterGetRefTable, '', false, false)]
    local procedure MyProcedure(DocumentAttachment: Record "Document Attachment"; var RecRef: RecordRef)
    var
        OneDrive: Record OneDrive;

    begin
        case DocumentAttachment."Table ID" of
            DATABASE::OneDrive:
                begin
                    RecRef.Open(DATABASE::OneDrive);
                    if OneDrive.Get(DocumentAttachment."No.") then
                        RecRef.GetTable(OneDrive);
                end;
        end;
    end;

    var
        myInt: Integer;
}