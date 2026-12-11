package com.portafolio.evidencias.dto;

public class AparienciaDTO {

    private final boolean tieneFotoPerfil;
    private final long fotoPerfilVersion;
    private final boolean tieneIconoMarca;
    private final long iconoMarcaVersion;

    public AparienciaDTO(boolean tieneFotoPerfil,
                         Long fotoPerfilVersion,
                         boolean tieneIconoMarca,
                         Long iconoMarcaVersion) {
        this.tieneFotoPerfil = tieneFotoPerfil;
        this.fotoPerfilVersion = fotoPerfilVersion != null ? fotoPerfilVersion : 0L;
        this.tieneIconoMarca = tieneIconoMarca;
        this.iconoMarcaVersion = iconoMarcaVersion != null ? iconoMarcaVersion : 0L;
    }

    public static AparienciaDTO vacia() {
        return new AparienciaDTO(false, 0L, false, 0L);
    }

    public boolean isTieneFotoPerfil() {
        return tieneFotoPerfil;
    }

    public long getFotoPerfilVersion() {
        return fotoPerfilVersion;
    }

    public boolean isTieneIconoMarca() {
        return tieneIconoMarca;
    }

    public long getIconoMarcaVersion() {
        return iconoMarcaVersion;
    }

    public String getFotoPerfilUrl() {
        return tieneFotoPerfil ? "/media/perfil-foto?v=" + fotoPerfilVersion : "";
    }

    public String getIconoMarcaUrl() {
        return tieneIconoMarca ? "/media/brand-icon?v=" + iconoMarcaVersion : "";
    }
}
