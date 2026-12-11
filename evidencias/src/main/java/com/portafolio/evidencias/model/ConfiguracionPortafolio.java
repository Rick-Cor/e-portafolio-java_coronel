package com.portafolio.evidencias.model;

import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.Id;
import jakarta.persistence.Lob;
import jakarta.persistence.Table;

@Entity
@Table(name = "configuracion_portafolio")
public class ConfiguracionPortafolio {

    public static final Long SINGLETON_ID = 1L;

    @Id
    private Long id = SINGLETON_ID;

    @Lob
    @Column(name = "foto_perfil", columnDefinition = "MEDIUMBLOB")
    private byte[] fotoPerfil;

    @Column(name = "foto_perfil_tipo", length = 100)
    private String fotoPerfilTipo;

    @Column(name = "foto_perfil_version", nullable = false)
    private Long fotoPerfilVersion = 0L;

    @Column(name = "tiene_foto_perfil", nullable = false)
    private boolean tieneFotoPerfil = false;

    @Lob
    @Column(name = "icono_marca", columnDefinition = "MEDIUMBLOB")
    private byte[] iconoMarca;

    @Column(name = "icono_marca_tipo", length = 100)
    private String iconoMarcaTipo;

    @Column(name = "icono_marca_version", nullable = false)
    private Long iconoMarcaVersion = 0L;

    @Column(name = "tiene_icono_marca", nullable = false)
    private boolean tieneIconoMarca = false;

    public ConfiguracionPortafolio() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public byte[] getFotoPerfil() {
        return fotoPerfil;
    }

    public void setFotoPerfil(byte[] fotoPerfil) {
        this.fotoPerfil = fotoPerfil;
    }

    public String getFotoPerfilTipo() {
        return fotoPerfilTipo;
    }

    public void setFotoPerfilTipo(String fotoPerfilTipo) {
        this.fotoPerfilTipo = fotoPerfilTipo;
    }

    public Long getFotoPerfilVersion() {
        return fotoPerfilVersion;
    }

    public void setFotoPerfilVersion(Long fotoPerfilVersion) {
        this.fotoPerfilVersion = fotoPerfilVersion;
    }

    public boolean isTieneFotoPerfil() {
        return tieneFotoPerfil;
    }

    public void setTieneFotoPerfil(boolean tieneFotoPerfil) {
        this.tieneFotoPerfil = tieneFotoPerfil;
    }

    public byte[] getIconoMarca() {
        return iconoMarca;
    }

    public void setIconoMarca(byte[] iconoMarca) {
        this.iconoMarca = iconoMarca;
    }

    public String getIconoMarcaTipo() {
        return iconoMarcaTipo;
    }

    public void setIconoMarcaTipo(String iconoMarcaTipo) {
        this.iconoMarcaTipo = iconoMarcaTipo;
    }

    public Long getIconoMarcaVersion() {
        return iconoMarcaVersion;
    }

    public void setIconoMarcaVersion(Long iconoMarcaVersion) {
        this.iconoMarcaVersion = iconoMarcaVersion;
    }

    public boolean isTieneIconoMarca() {
        return tieneIconoMarca;
    }

    public void setTieneIconoMarca(boolean tieneIconoMarca) {
        this.tieneIconoMarca = tieneIconoMarca;
    }
}
