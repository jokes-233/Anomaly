# Product dependency inventory; archive and SPDX algorithms live in the shared framework.
function Get-AnomalySbomDependencies([string]$Component) {
    $all = @(
        [pscustomobject]@{
            Id = 'SPDXRef-Dependency-imgui'; Name = 'Dear ImGui'; Version = '1.91.9b'
            License = 'MIT'; Source = 'https://github.com/ocornut/imgui/tree/v1.91.9b'
        },
        [pscustomobject]@{
            Id = 'SPDXRef-Dependency-minhook'; Name = 'MinHook'; Version = '1.3.4'
            License = 'BSD-2-Clause'; Source = 'https://github.com/TsudaKageyu/minhook/tree/v1.3.4'
        },
        [pscustomobject]@{
            Id = 'SPDXRef-Dependency-nlohmann-json'; Name = 'JSON for Modern C++'; Version = '3.11.3'
            License = 'MIT'; Source = 'https://github.com/nlohmann/json/tree/v3.11.3'
        },
        [pscustomobject]@{
            Id = 'SPDXRef-Dependency-json-schema-validator'; Name = 'Modern C++ JSON schema validator'; Version = '2.3.0'
            License = 'MIT'; Source = 'https://github.com/pboettch/json-schema-validator/tree/2.3.0'
        }
    )
    switch ($Component) {
        'Runtime' { return $all }
        'Tools' { return @($all | Where-Object { $_.Name -in @(
            'JSON for Modern C++', 'Modern C++ JSON schema validator') }) }
        default { return @() }
    }
}

. (Join-Path $PSScriptRoot 'ABCFrameworkTools.ps1')
. (Resolve-ABCFrameworkTool 'tools/release_artifacts.ps1') -BrandPascal 'Anomaly' -NamespaceBaseUri 'https://anomalynte.org/spdx' -DependencyProvider ${function:Get-AnomalySbomDependencies}
