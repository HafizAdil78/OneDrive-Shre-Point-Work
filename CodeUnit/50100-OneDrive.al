codeunit 50100 OneDriveHandler1
{
    procedure UploadFilesToOneDrive(DocAttach: Record "Document Attachment"; OneDriveRec: Record OneDrive)
    var
        HttpClient: HttpClient;
        HttpRequestMessage: HttpRequestMessage;
        HttpResponseMessage: HttpResponseMessage;
        Headers: HttpHeaders;
        ContentHeader: HttpHeaders;
        RequestContent: HttpContent;
        JsonResponse: JsonObject;
        AuthToken: SecretText;
        OneDriveFileUrl: Text;
        ResponseText: Text;
        OutStream: OutStream;
        FileContent: InStream;
        TempBlob: Codeunit "Temp Blob";
        FileName: Text;
        TenantMedia: Record "Tenant Media";
        MimeType: Text;
        ClientId: Text;
        OneDriveUrl: Text;
    begin
        // Get OAuth token
        AuthToken := GetOAuthToken(OneDriveRec);

        if AuthToken.IsEmpty() then
            Error('Failed to obtain access token.');
        DocAttach.SetRange("Table ID", DATABASE::OneDrive);
        if DocAttach.FindFirst() then
            if DocAttach."Document Reference ID".HasValue then begin
                TempBlob.CreateOutStream(OutStream);
                DocAttach."Document Reference ID".ExportStream(OutStream);
                TempBlob.CreateInStream(FileContent);
                FileName := DocAttach."File Name" + '.' + DocAttach."File Extension";
                if TenantMedia.Get(DocAttach."Document Reference ID".MediaId) then
                    MimeType := TenantMedia."Mime Type";
            end;

        // Define the OneDrive folder URL
        OneDriveFileUrl := OneDriveRec."OneDrive URL" + FileName + ':/content';
        // Initialize the HTTP request
        HttpRequestMessage.SetRequestUri(OneDriveFileUrl);
        HttpRequestMessage.Method := 'PUT';
        HttpRequestMessage.GetHeaders(Headers);
        Headers.Add('Authorization', SecretStrSubstNo('Bearer %1', AuthToken));
        RequestContent.GetHeaders(ContentHeader);
        ContentHeader.Clear();
        if FileName.EndsWith('.png') then
            ContentHeader.Add('Content-Type', 'image/png')
        else if FileName.EndsWith('.pdf') then
            ContentHeader.Add('Content-Type', 'application/pdf')
        else if FileName.EndsWith('.csv') then
            ContentHeader.Add('Content-Type', 'text/csv')
        else if FileName.EndsWith('.txt') then
            ContentHeader.Add('Content-Type', 'text/plain')
        else if FileName.EndsWith('.xlsx') then
            ContentHeader.Add('Content-Type', 'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet')
        else if FileName.EndsWith('.docx') then
            ContentHeader.Add('Content-Type', 'application/vnd.openxmlformats-officedocument.wordprocessingml.document')
        else
            ContentHeader.Add('Content-Type', 'application/octet-stream');
        HttpRequestMessage.Content.WriteFrom(FileContent);

        // Send the HTTP request
        if HttpClient.Send(HttpRequestMessage, HttpResponseMessage) then begin
            // Log the status code for debugging
            //Message('HTTP Status Code: %1', HttpResponseMessage.HttpStatusCode());

            if HttpResponseMessage.IsSuccessStatusCode() then begin
                HttpResponseMessage.Content.ReadAs(ResponseText);
                JsonResponse.ReadFrom(ResponseText);
                Message(ResponseText);
            end else begin
                //Report errors!
                HttpResponseMessage.Content.ReadAs(ResponseText);
                Error('Failed to upload files to OneDrive: %1 %2', HttpResponseMessage.HttpStatusCode(), ResponseText);
            end;
        end else
            Error('Failed to send HTTP request to OneDrive');
    end;

    var
        OneDrive_rec: Record OneDrive;

    procedure GetOAuthToken(OneDriveRec: Record OneDrive) AuthToken: SecretText
    var
        ClientID: Text;
        ClientSecret: Text;
        TenantID: Text;
        AccessTokenURL: Text;
        OAuth2: Codeunit OAuth2;
        Scopes: List of [Text];
    begin
        ClientID := OneDriveRec."CLient ID";
        ClientSecret := OneDriveRec."CLient Secret";
        TenantID := OneDriveRec."Tenant ID";
        AccessTokenURL := OneDriveRec."Access Token";
        Scopes.Add(OneDriveRec.Scope);
        if not OAuth2.AcquireTokenWithClientCredentials(ClientID, ClientSecret, AccessTokenURL, '', Scopes, AuthToken) then
            Error('Failed to get access token from response\%1', GetLastErrorText());
        Clear(OneDrive_rec);
    end;
}