package com.portafolio.evidencias.service;

import com.portafolio.evidencias.dto.AparienciaDTO;
import com.portafolio.evidencias.dto.MediaData;
import com.portafolio.evidencias.model.ConfiguracionPortafolio;
import com.portafolio.evidencias.repository.ConfiguracionPortafolioRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.util.Optional;

@Service
public class AparienciaService {

    /**
     * Límite seguro de 4 MB por imagen (respetando holgadamente el límite
     * de transacción de TiDB Cloud Serverless de 6 MB por entrada).
     */
    public static final long MAX_IMAGE_SIZE_BYTES = 4L * 1024L * 1024L;

    private final ConfiguracionPortafolioRepository configuracionRepository;

    public AparienciaService(ConfiguracionPortafolioRepository configuracionRepository) {
        this.configuracionRepository = configuracionRepository;
    }

    @Transactional(readOnly = true)
    public AparienciaDTO obtenerApariencia() {
        return configuracionRepository.findResumenApariencia()
                .orElseGet(AparienciaDTO::vacia);
    }

    @Transactional(readOnly = true)
    public Optional<MediaData> obtenerFotoPerfilBinario() {
        return configuracionRepository.findFotoPerfilActiva()
                .filter(p -> p.getFotoPerfil() != null && p.getFotoPerfil().length > 0 && p.getFotoPerfilTipo() != null)
                .map(p -> new MediaData(p.getFotoPerfil(), p.getFotoPerfilTipo(), p.getFotoPerfilVersion()));
    }

    @Transactional(readOnly = true)
    public Optional<MediaData> obtenerIconoMarcaBinario() {
        return configuracionRepository.findIconoMarcaActivo()
                .filter(p -> p.getIconoMarca() != null && p.getIconoMarca().length > 0 && p.getIconoMarcaTipo() != null)
                .map(p -> new MediaData(p.getIconoMarca(), p.getIconoMarcaTipo(), p.getIconoMarcaVersion()));
    }

    @Transactional
    public void actualizarFotoPerfil(MultipartFile archivo) {
        ValidatedImage img = validarImagen(archivo);
        ConfiguracionPortafolio config = obtenerOCrearConfiguracion();
        config.setFotoPerfil(img.bytes());
        config.setFotoPerfilTipo(img.mimeType());
        config.setFotoPerfilVersion(System.currentTimeMillis());
        config.setTieneFotoPerfil(true);
        configuracionRepository.save(config);
    }

    @Transactional
    public void restaurarFotoPerfil() {
        ConfiguracionPortafolio config = configuracionRepository
                .findById(ConfiguracionPortafolio.SINGLETON_ID)
                .orElse(null);
        if (config != null) {
            config.setFotoPerfil(null);
            config.setFotoPerfilTipo(null);
            config.setFotoPerfilVersion(System.currentTimeMillis());
            config.setTieneFotoPerfil(false);
            configuracionRepository.save(config);
        }
    }

    @Transactional
    public void actualizarIconoMarca(MultipartFile archivo) {
        ValidatedImage img = validarImagen(archivo);
        ConfiguracionPortafolio config = obtenerOCrearConfiguracion();
        config.setIconoMarca(img.bytes());
        config.setIconoMarcaTipo(img.mimeType());
        config.setIconoMarcaVersion(System.currentTimeMillis());
        config.setTieneIconoMarca(true);
        configuracionRepository.save(config);
    }

    @Transactional
    public void restaurarIconoMarca() {
        ConfiguracionPortafolio config = configuracionRepository
                .findById(ConfiguracionPortafolio.SINGLETON_ID)
                .orElse(null);
        if (config != null) {
            config.setIconoMarca(null);
            config.setIconoMarcaTipo(null);
            config.setIconoMarcaVersion(System.currentTimeMillis());
            config.setTieneIconoMarca(false);
            configuracionRepository.save(config);
        }
    }

    private ConfiguracionPortafolio obtenerOCrearConfiguracion() {
        return configuracionRepository.findById(ConfiguracionPortafolio.SINGLETON_ID)
                .orElseGet(() -> {
                    ConfiguracionPortafolio nueva = new ConfiguracionPortafolio();
                    nueva.setId(ConfiguracionPortafolio.SINGLETON_ID);
                    return nueva;
                });
    }

    private ValidatedImage validarImagen(MultipartFile archivo) {
        if (archivo == null || archivo.isEmpty()) {
            throw new IllegalArgumentException("Debes seleccionar una imagen antes de guardar.");
        }
        if (archivo.getSize() > MAX_IMAGE_SIZE_BYTES) {
            throw new IllegalArgumentException("La imagen excede el límite máximo permitido de 4 MB.");
        }

        byte[] bytes;
        try {
            bytes = archivo.getBytes();
        } catch (IOException e) {
            throw new IllegalArgumentException("No se pudo leer el archivo subido. Inténtalo de nuevo.");
        }

        if (bytes.length == 0) {
            throw new IllegalArgumentException("El archivo seleccionado está vacío.");
        }
        if (bytes.length > MAX_IMAGE_SIZE_BYTES) {
            throw new IllegalArgumentException("La imagen excede el límite máximo permitido de 4 MB.");
        }

        String mimeDetectado = detectarMimePorFirma(bytes);
        if (mimeDetectado == null) {
            throw new IllegalArgumentException("Formato no soportado. Usa únicamente imágenes PNG, JPG, WEBP o GIF válidas.");
        }

        return new ValidatedImage(bytes, mimeDetectado);
    }

    /**
     * Valida la firma binaria (magic bytes) para garantizar que el archivo es una
     * imagen raster real y rechazar formatos peligrosos como SVG/HTML renombrados.
     */
    private String detectarMimePorFirma(byte[] data) {
        if (data.length >= 8
                && (data[0] & 0xFF) == 0x89
                && data[1] == 0x50
                && data[2] == 0x4E
                && data[3] == 0x47
                && data[4] == 0x0D
                && data[5] == 0x0A
                && data[6] == 0x1A
                && data[7] == 0x0A) {
            return "image/png";
        }

        if (data.length >= 3
                && (data[0] & 0xFF) == 0xFF
                && (data[1] & 0xFF) == 0xD8
                && (data[2] & 0xFF) == 0xFF) {
            return "image/jpeg";
        }

        if (data.length >= 12
                && data[0] == 'R' && data[1] == 'I' && data[2] == 'F' && data[3] == 'F'
                && data[8] == 'W' && data[9] == 'E' && data[10] == 'B' && data[11] == 'P') {
            return "image/webp";
        }

        if (data.length >= 6
                && data[0] == 'G' && data[1] == 'I' && data[2] == 'F' && data[3] == '8'
                && (data[4] == '7' || data[4] == '9') && data[5] == 'a') {
            return "image/gif";
        }

        return null;
    }

    private record ValidatedImage(byte[] bytes, String mimeType) {
    }
}
