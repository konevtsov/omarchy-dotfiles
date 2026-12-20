from zipfile import ZipFile
with ZipFile('codex-actions.vsix', 'w') as archive:
    for name in ('package.json', 'extension.js', 'schema.json'):
        archive.write(name, 'extension/' + name)
    archive.writestr('[Content_Types].xml', '''<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
    <Default Extension="json" ContentType="application/json"/>
    <Default Extension="js" ContentType="application/javascript"/>
    <Default Extension="vsixmanifest" ContentType="text/xml"/></Types>''')
    archive.writestr('extension.vsixmanifest', '''<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011">
    <Metadata><Identity Language="en-US" Id="codex-actions" Version="1.1.0" Publisher="local"/>
    <DisplayName>Codex Prompt</DisplayName><Description>Codex Prompt</Description>
    <Properties><Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.90.0"/></Properties></Metadata>
    <Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>
    <Assets><Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true"/></Assets></PackageManifest>''')
