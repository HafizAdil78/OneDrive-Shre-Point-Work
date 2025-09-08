table 50100 OneDrive
{
    DataClassification = ToBeClassified;

    fields
    {
        field(50100; No; Code[20])
        {
            DataClassification = ToBeClassified;
    }
        
        field(50101; "Client Secret"; Text[100])
        {
            DataClassification = ToBeClassified;

        }
       field(50102; "Client ID"; Text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(50103; "Access Token"; Text[250])
        {
            DataClassification = ToBeClassified;

        }
        field(50104; "Scope"; Text[100])
        {
            DataClassification = ToBeClassified;

        }
        field(50105; "Tenant ID"; Text[100])
        {
            DataClassification = ToBeClassified;
            
        }
         field(50106; "OneDrive URL"; Text[250])
        {
            DataClassification = ToBeClassified;
            
        }
    }
    
    keys
    {
        key(Key1; No)
        {
            Clustered = true;
        }
    }
    
    fieldgroups
    {
        // Add changes to field groups here
    }
    
    var
        myInt: Integer;
    
    trigger OnInsert()
    begin
        
    end;
    
    trigger OnModify()
    begin
        
    end;
    
    trigger OnDelete()
    begin
        
    end;
    
    trigger OnRename()
    begin
        
    end;
    
}