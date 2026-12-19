from zipfile import ZipFile
with ZipFile('dotfiles-toggle.vsix', 'w') as archive:
    for name in ('package.json', 'extension.js'):
        archive.write(name, 'extension/' + name)
    archive.writestr('[Content_Types].xml', '''<Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types">
    <Default Extension="json" ContentType="application/json"/>
    <Default Extension="js" ContentType="application/javascript"/>
    <Default Extension="vsixmanifest" ContentType="text/xml"/></Types>''')
    archive.writestr('extension.vsixmanifest', '''<PackageManifest Version="2.0.0" xmlns="http://schemas.microsoft.com/developer/vsx-schema/2011">
    <Metadata><Identity Language="en-US" Id="dotfiles-toggle" Version="1.0.0" Publisher="local"/>
    <DisplayName>Toggle Dotfiles</DisplayName><Description>Toggle dotfiles in Explorer</Description>
    <Properties><Property Id="Microsoft.VisualStudio.Code.Engine" Value="^1.85.0"/></Properties></Metadata>
    <Installation><InstallationTarget Id="Microsoft.VisualStudio.Code"/></Installation>
    <Assets><Asset Type="Microsoft.VisualStudio.Code.Manifest" Path="extension/package.json" Addressable="true"/></Assets></PackageManifest>''')
