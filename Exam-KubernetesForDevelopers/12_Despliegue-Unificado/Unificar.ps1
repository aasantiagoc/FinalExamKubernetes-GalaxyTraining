$rootPath = "F:\Cursos\20_Kubernetes\Examen\Exam-KubernetesForDevelopers\12_Despliegue-Unificado"
$outputFile = "F:\Cursos\20_Kubernetes\Examen\Exam-KubernetesForDevelopers\12_Despliegue-Unificado\FicheroUnificado.yml"

# Si el archivo existe, lo borramos para empezar limpio
if (Test-Path $outputFile) {
    Remove-Item $outputFile
}

# Obtener todos los archivos .yml de manera recursiva y ordenados
$files = Get-ChildItem -Path $rootPath -Recurse -Filter *.yaml |
         Where-Object { $_.FullName -ne $outputFile } |
         Sort-Object FullName
# Mostrar archivos encontrados
Write-Host "Archivos YML encontrados:`n"
$files | ForEach-Object { Write-Host $_.FullName }

Write-Host "Previo al foreach"
foreach ($file in $files) {
	Write-Host "Ingrese al foreach"
    # Escribir nombre del archivo
    Add-Content -Path $outputFile -Value "### Archivo: $($file.FullName)"

    # Copiar contenido
    # Procesar el contenido línea por línea
    Get-Content $file.FullName |
        Where-Object {
            $_.Trim().Length -gt 0 -and   # no vacías
            -not $_.Trim().StartsWith('#') # no comentarios
        } |
        Add-Content -Path $outputFile

    # Separador
    Add-Content -Path $outputFile -Value "---"
    Add-Content -Path $outputFile -Value ""
}

Write-Host "Proceso completado. Archivo generado en: $outputFile"
