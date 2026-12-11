package com.portafolio.evidencias.repository;

import com.portafolio.evidencias.dto.AparienciaDTO;
import com.portafolio.evidencias.model.ConfiguracionPortafolio;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.Optional;

@Repository
public interface ConfiguracionPortafolioRepository extends JpaRepository<ConfiguracionPortafolio, Long> {

    interface FotoPerfilProjection {
        byte[] getFotoPerfil();
        String getFotoPerfilTipo();
        Long getFotoPerfilVersion();
    }

    interface IconoMarcaProjection {
        byte[] getIconoMarca();
        String getIconoMarcaTipo();
        Long getIconoMarcaVersion();
    }

    @Query("SELECT new com.portafolio.evidencias.dto.AparienciaDTO(" +
           "c.tieneFotoPerfil, c.fotoPerfilVersion, c.tieneIconoMarca, c.iconoMarcaVersion) " +
           "FROM ConfiguracionPortafolio c WHERE c.id = 1")
    Optional<AparienciaDTO> findResumenApariencia();

    @Query("SELECT c.fotoPerfil AS fotoPerfil, c.fotoPerfilTipo AS fotoPerfilTipo, c.fotoPerfilVersion AS fotoPerfilVersion " +
           "FROM ConfiguracionPortafolio c WHERE c.id = 1 AND c.tieneFotoPerfil = true")
    Optional<FotoPerfilProjection> findFotoPerfilActiva();

    @Query("SELECT c.iconoMarca AS iconoMarca, c.iconoMarcaTipo AS iconoMarcaTipo, c.iconoMarcaVersion AS iconoMarcaVersion " +
           "FROM ConfiguracionPortafolio c WHERE c.id = 1 AND c.tieneIconoMarca = true")
    Optional<IconoMarcaProjection> findIconoMarcaActivo();
}
