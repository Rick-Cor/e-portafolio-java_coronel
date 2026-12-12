package com.portafolio.evidencias.service;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.InputStream;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.text.Normalizer;
import java.util.Locale;
import java.util.Set;
import java.util.function.Predicate;

@Service
public class EvidenciasStorageService {

    private static final Logger log = LoggerFactory.getLogger(EvidenciasStorageService.class);

    public static final String PREFIJO_URL = "/evidencias/";
    private static final Set<String> EXTENSIONES_PERMITIDAS = Set.of(
            "pdf", "png", "jpg", "jpeg", "webp", "gif", "apk", "zip", "rar"
    );
    private static final int MAX_BASE_NAME_LENGTH = 120;

    private final Path storageDir;

    @Autowired
    public EvidenciasStorageService(@Value("${app.evidencias.dir:}") String configuredDir) {
        this.storageDir = resolverDirectorio(configuredDir);
        inicializarDirectorio();
    }

    private Path resolverDirectorio(String configuredDir) {
        if (configuredDir != null && !configuredDir.trim().isEmpty()) {
            return Paths.get(configuredDir.trim()).toAbsolutePath().normalize();
        }
        // En Azure App Service Linux (WEBSITES_ENABLE_APP_SERVICE_STORAGE=true),
        // /home/site reside en almacenamiento persistente que sobrevive reinicios y reposos.
        String azureInstance = System.getenv("WEBSITE_INSTANCE_ID");
        Path azureHomeSite = Paths.get("/home/site");
        if (azureInstance != null && !azureInstance.isBlank() && Files.isDirectory(azureHomeSite)) {
            return azureHomeSite.resolve("evidencias").toAbsolutePath().normalize();
        }
        return Paths.get("src/main/resources/static/evidencias").toAbsolutePath().normalize();
    }

    private void inicializarDirectorio() {
        try {
            Files.createDirectories(storageDir);
            boolean escribible = Files.isWritable(storageDir);
            log.info("Directorio de almacenamiento de evidencias: {} (escribible={})", storageDir, escribible);
            if (!escribible) {
                log.error("ADVERTENCIA: El directorio de evidencias NO tiene permisos de escritura: {}", storageDir);
            }
        } catch (IOException e) {
            log.error("No se pudo crear el directorio de almacenamiento de evidencias en {}: {}", storageDir, e.getMessage(), e);
        }
    }

    public Path obtenerDirectorioAlmacenamiento() {
        return storageDir;
    }

    public String guardarArchivo(MultipartFile archivo,
                                 String urlActualEvidencia,
                                 Predicate<String> urlYaEnUso) throws IOException {
        if (archivo == null || archivo.isEmpty()) {
            throw new IllegalArgumentException("El archivo seleccionado está vacío.");
        }

        String nombreLimpio = limpiarYValidarNombre(archivo.getOriginalFilename());
        String urlCandidata = PREFIJO_URL + nombreLimpio;

        // Evita sobrescribir un archivo ya usado por otra evidencia diferente
        boolean existeEnDisco = Files.exists(storageDir.resolve(nombreLimpio));
        boolean existeEnBd = urlYaEnUso != null && urlYaEnUso.test(urlCandidata);
        if (!urlCandidata.equals(urlActualEvidencia) && (existeEnDisco || existeEnBd)) {
            int punto = nombreLimpio.lastIndexOf('.');
            String base = nombreLimpio.substring(0, punto);
            String ext = nombreLimpio.substring(punto);
            nombreLimpio = base + "_" + System.currentTimeMillis() + ext;
            urlCandidata = PREFIJO_URL + nombreLimpio;
        }

        Files.createDirectories(storageDir);
        Path archivoFinal = storageDir.resolve(nombreLimpio).normalize();
        if (!archivoFinal.startsWith(storageDir)) {
            throw new IllegalArgumentException("Nombre de archivo inválido.");
        }

        Path tempFile = Files.createTempFile(storageDir, ".upload_", ".tmp");
        try (InputStream inputStream = archivo.getInputStream()) {
            Files.copy(inputStream, tempFile, StandardCopyOption.REPLACE_EXISTING);
            Files.move(tempFile, archivoFinal, StandardCopyOption.REPLACE_EXISTING);
        } catch (IOException | RuntimeException e) {
            try {
                Files.deleteIfExists(tempFile);
            } catch (IOException ignored) {
            }
            throw e;
        }

        log.info("Evidencia guardada en almacenamiento persistente: {}", archivoFinal);
        return urlCandidata;
    }

    public void eliminarArchivoSiExiste(String imagenUrl) {
        if (imagenUrl == null || !imagenUrl.startsWith(PREFIJO_URL)) {
            return;
        }
        String nombreArchivo = imagenUrl.substring(PREFIJO_URL.length());
        if (nombreArchivo.isEmpty() || nombreArchivo.contains("/") || nombreArchivo.contains("\\") || nombreArchivo.contains("..")) {
            return;
        }
        try {
            Path objetivo = storageDir.resolve(nombreArchivo).normalize();
            if (objetivo.startsWith(storageDir) && Files.isRegularFile(objetivo)) {
                Files.deleteIfExists(objetivo);
                log.info("Archivo obsoleto eliminado del almacenamiento: {}", objetivo);
            }
        } catch (IOException e) {
            log.warn("No se pudo eliminar el archivo antiguo {}: {}", imagenUrl, e.getMessage());
        }
    }

    private String limpiarYValidarNombre(String original) {
        if (original == null || original.trim().isEmpty()) {
            throw new IllegalArgumentException("El archivo no tiene un nombre válido.");
        }

        String soloNombre = Paths.get(original.replace('\\', '/')).getFileName().toString().trim();
        int ultimoPunto = soloNombre.lastIndexOf('.');
        if (ultimoPunto <= 0 || ultimoPunto == soloNombre.length() - 1) {
            throw new IllegalArgumentException("El archivo debe tener una extensión válida (PDF, PNG, JPG, WEBP, GIF, APK, ZIP o RAR).");
        }

        String extension = soloNombre.substring(ultimoPunto + 1).toLowerCase(Locale.ROOT);
        if (!EXTENSIONES_PERMITIDAS.contains(extension)) {
            throw new IllegalArgumentException(
                    "Formato '." + extension + "' no permitido. Formatos soportados: PDF, PNG, JPG, WEBP, GIF, APK, ZIP y RAR."
            );
        }

        String baseSinAcentos = Normalizer.normalize(soloNombre.substring(0, ultimoPunto), Normalizer.Form.NFD)
                .replaceAll("\\p{InCombiningDiacriticalMarks}+", "");
        String baseLimpia = baseSinAcentos
                .replaceAll("[^a-zA-Z0-9._-]", "_")
                .replaceAll("_+", "_")
                .replaceAll("^[._-]+|[._-]+$", "");

        if (baseLimpia.isEmpty()) {
            baseLimpia = "evidencia_" + System.currentTimeMillis();
        } else if (baseLimpia.length() > MAX_BASE_NAME_LENGTH) {
            baseLimpia = baseLimpia.substring(0, MAX_BASE_NAME_LENGTH);
        }

        return baseLimpia + "." + extension;
    }
}
