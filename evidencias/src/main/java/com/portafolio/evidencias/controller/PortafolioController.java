package com.portafolio.evidencias.controller;

import com.portafolio.evidencias.dto.AparienciaDTO;
import com.portafolio.evidencias.dto.MediaData;
import com.portafolio.evidencias.model.Evidencia;
import com.portafolio.evidencias.model.Usuario;
import com.portafolio.evidencias.repository.EvidenciaRepository;
import com.portafolio.evidencias.repository.UsuarioRepository;
import com.portafolio.evidencias.service.AparienciaService;
import jakarta.servlet.http.HttpSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.CacheControl;
import org.springframework.http.MediaType;
import org.springframework.http.ResponseEntity;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.multipart.MultipartFile;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardCopyOption;
import java.util.ArrayList;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;
import java.util.concurrent.TimeUnit;

@Controller
public class PortafolioController {

    @Autowired
    private EvidenciaRepository evidenciaRepository;

    @Autowired
    private UsuarioRepository usuarioRepository;

    @Autowired
    private AparienciaService aparienciaService;

    // Directorio donde se guardan físicamente los archivos de evidencias subidos
    private static final String CARPETA_SUBIDAS = "src/main/resources/static/evidencias/";

    // --- Ordenamiento seguro por número de semana e ID ---
    private List<Evidencia> ordenarEvidenciasSeguro(List<Evidencia> listaOriginal) {
        List<Evidencia> listaModificable = new ArrayList<>(listaOriginal);

        listaModificable.sort((a, b) -> {
            int numA = extraerNumeroSemana(a.getSemana());
            int numB = extraerNumeroSemana(b.getSemana());
            int cmp = Integer.compare(numA, numB);
            if (cmp != 0) {
                return cmp;
            }
            Long idA = a.getId() != null ? a.getId() : 0L;
            Long idB = b.getId() != null ? b.getId() : 0L;
            return Long.compare(idA, idB);
        });

        return listaModificable;
    }

    private int extraerNumeroSemana(String semana) {
        if (semana == null) {
            return 0;
        }
        String soloDigitos = semana.replaceAll("[^0-9]", "");
        if (soloDigitos.isEmpty()) {
            return 0;
        }
        try {
            return Integer.parseInt(soloDigitos);
        } catch (NumberFormatException e) {
            return Integer.MAX_VALUE;
        }
    }

    private List<String> extraerSemanasUnicas(List<Evidencia> evidencias) {
        Set<String> semanas = new LinkedHashSet<>();
        for (Evidencia e : evidencias) {
            String sem = (e.getSemana() == null || e.getSemana().trim().isEmpty())
                    ? "Sin semana"
                    : e.getSemana().trim();
            semanas.add(sem);
        }
        return new ArrayList<>(semanas);
    }

    // Página principal pública (disponible en /, /index y /inicio)
    @GetMapping({"/", "/index", "/inicio"})
    public String inicio(Model model) {
        List<Evidencia> listaOrdenada = ordenarEvidenciasSeguro(evidenciaRepository.findAll());
        List<String> semanasUnicas = extraerSemanasUnicas(listaOrdenada);
        AparienciaDTO apariencia = aparienciaService.obtenerApariencia();

        model.addAttribute("evidencias", listaOrdenada);
        model.addAttribute("semanasUnicas", semanasUnicas);
        model.addAttribute("totalSemanas", semanasUnicas.size());
        model.addAttribute("apariencia", apariencia);
        return "index";
    }

    // Servir dinámicamente la foto de perfil almacenada en BD
    @GetMapping("/media/perfil-foto")
    public ResponseEntity<byte[]> obtenerFotoPerfil() {
        return construirRespuestaMedia(aparienciaService.obtenerFotoPerfilBinario());
    }

    // Servir dinámicamente el icono superior (navbar/favicon) almacenado en BD
    @GetMapping("/media/brand-icon")
    public ResponseEntity<byte[]> obtenerIconoMarca() {
        return construirRespuestaMedia(aparienciaService.obtenerIconoMarcaBinario());
    }

    private ResponseEntity<byte[]> construirRespuestaMedia(Optional<MediaData> mediaOpt) {
        if (mediaOpt.isEmpty()) {
            return ResponseEntity.notFound().build();
        }
        MediaData media = mediaOpt.get();
        return ResponseEntity.ok()
                .contentType(MediaType.parseMediaType(media.getContentType()))
                .cacheControl(CacheControl.maxAge(365, TimeUnit.DAYS).cachePublic().immutable())
                .eTag("\"" + media.getVersion() + "\"")
                .header("X-Content-Type-Options", "nosniff")
                .body(media.getBytes());
    }

    // Mostrar vista de Login
    @GetMapping("/login")
    public String mostrarLogin(HttpSession session, Model model) {
        if (session.getAttribute("usuarioLogueado") != null) {
            return "redirect:/dashboard";
        }
        model.addAttribute("apariencia", aparienciaService.obtenerApariencia());
        return "login";
    }

    // Procesar formulario de Login
    @PostMapping("/login")
    public String procesarLogin(@RequestParam String correo,
                                @RequestParam String password,
                                HttpSession session,
                                Model model) {
        Usuario usuario = usuarioRepository.findByCorreoAndPassword(correo, password);
        if (usuario != null) {
            session.setAttribute("usuarioLogueado", usuario);
            return "redirect:/dashboard";
        } else {
            model.addAttribute("error", "Correo o contraseña incorrectos.");
            model.addAttribute("correoIngresado", correo);
            model.addAttribute("apariencia", aparienciaService.obtenerApariencia());
            return "login";
        }
    }

    // Mostrar Panel de Administración (Protegido por sesión)
    @GetMapping("/dashboard")
    public String mostrarDashboard(@RequestParam(value = "tab", required = false, defaultValue = "evidencias") String tab,
                                   HttpSession session,
                                   Model model) {
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");
        if (usuario == null) {
            return "redirect:/login";
        }

        List<Evidencia> listaOrdenada = ordenarEvidenciasSeguro(evidenciaRepository.findAll());
        List<String> semanasUnicas = extraerSemanasUnicas(listaOrdenada);
        AparienciaDTO apariencia = aparienciaService.obtenerApariencia();

        model.addAttribute("usuario", usuario);
        model.addAttribute("evidencias", listaOrdenada);
        model.addAttribute("semanasUnicas", semanasUnicas);
        model.addAttribute("totalSemanas", semanasUnicas.size());
        model.addAttribute("apariencia", apariencia);
        model.addAttribute("tabActiva", "identidad".equalsIgnoreCase(tab) ? "identidad" : "evidencias");
        return "dashboard";
    }

    // Actualizar Foto de Perfil (Inicio) desde Dashboard Admin
    @PostMapping("/dashboard/apariencia/foto-perfil")
    public String actualizarFotoPerfil(@RequestParam("fotoPerfil") MultipartFile fotoPerfil,
                                       HttpSession session,
                                       RedirectAttributes redirectAttributes) {
        if (session.getAttribute("usuarioLogueado") == null) {
            return "redirect:/login";
        }

        try {
            aparienciaService.actualizarFotoPerfil(fotoPerfil);
            redirectAttributes.addFlashAttribute("mensajeExito", "Foto de perfil actualizada correctamente. Ya es visible en el inicio.");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensajeError", e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("mensajeError", "Error inesperado al guardar la foto de perfil.");
        }

        return "redirect:/dashboard?tab=identidad";
    }

    // Restaurar Foto de Perfil al monograma neón RC
    @PostMapping("/dashboard/apariencia/foto-perfil/restaurar")
    public String restaurarFotoPerfil(HttpSession session,
                                      RedirectAttributes redirectAttributes) {
        if (session.getAttribute("usuarioLogueado") == null) {
            return "redirect:/login";
        }

        try {
            aparienciaService.restaurarFotoPerfil();
            redirectAttributes.addFlashAttribute("mensajeExito", "Se restauró el monograma neón RC en tu perfil.");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("mensajeError", "Error al restaurar la foto de perfil.");
        }

        return "redirect:/dashboard?tab=identidad";
    }

    // Actualizar Icono Superior (Navbar y Favicon) desde Dashboard Admin
    @PostMapping("/dashboard/apariencia/icono-marca")
    public String actualizarIconoMarca(@RequestParam("iconoMarca") MultipartFile iconoMarca,
                                       HttpSession session,
                                       RedirectAttributes redirectAttributes) {
        if (session.getAttribute("usuarioLogueado") == null) {
            return "redirect:/login";
        }

        try {
            aparienciaService.actualizarIconoMarca(iconoMarca);
            redirectAttributes.addFlashAttribute("mensajeExito", "Icono superior actualizado correctamente en toda la navegación y pestaña.");
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("mensajeError", e.getMessage());
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("mensajeError", "Error inesperado al guardar el icono superior.");
        }

        return "redirect:/dashboard?tab=identidad";
    }

    // Restaurar Icono Superior al monograma neón RC
    @PostMapping("/dashboard/apariencia/icono-marca/restaurar")
    public String restaurarIconoMarca(HttpSession session,
                                      RedirectAttributes redirectAttributes) {
        if (session.getAttribute("usuarioLogueado") == null) {
            return "redirect:/login";
        }

        try {
            aparienciaService.restaurarIconoMarca();
            redirectAttributes.addFlashAttribute("mensajeExito", "Se restauró el icono neón RC predeterminado.");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("mensajeError", "Error al restaurar el icono superior.");
        }

        return "redirect:/dashboard?tab=identidad";
    }

    // Procesar la subida y creación de una nueva evidencia
    @PostMapping("/dashboard/subir")
    public String guardarEvidencia(@ModelAttribute Evidencia evidencia,
                                   @RequestParam("archivo") MultipartFile archivo,
                                   HttpSession session,
                                   RedirectAttributes redirectAttributes) {
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");
        if (usuario == null) {
            return "redirect:/login";
        }

        try {
            if (archivo != null && !archivo.isEmpty()) {
                String nombreLimpio = limpiarNombreArchivo(archivo.getOriginalFilename());
                Path rutaDestino = Paths.get(CARPETA_SUBIDAS).toAbsolutePath().normalize();
                Files.createDirectories(rutaDestino);

                Path archivoFinal = rutaDestino.resolve(nombreLimpio);
                Files.copy(archivo.getInputStream(), archivoFinal, StandardCopyOption.REPLACE_EXISTING);

                evidencia.setImagenUrl("/evidencias/" + nombreLimpio);
            } else if (evidencia.getImagenUrl() == null || evidencia.getImagenUrl().trim().isEmpty()) {
                evidencia.setImagenUrl("#");
            }

            evidenciaRepository.save(evidencia);
            redirectAttributes.addFlashAttribute("mensajeExito", "Evidencia registrada correctamente.");
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("mensajeError", "Error al guardar la evidencia: " + e.getMessage());
        }

        return "redirect:/dashboard";
    }

    // Procesar la edición de una evidencia existente (título, descripción, semana y archivo)
    @PostMapping("/dashboard/editar")
    public String editarEvidencia(@RequestParam("id") Long id,
                                  @RequestParam("semana") String semana,
                                  @RequestParam("titulo") String titulo,
                                  @RequestParam("descripcion") String descripcion,
                                  @RequestParam(value = "archivo", required = false) MultipartFile archivo,
                                  HttpSession session,
                                  RedirectAttributes redirectAttributes) {
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");
        if (usuario == null) {
            return "redirect:/login";
        }

        try {
            Optional<Evidencia> evidenciaOpt = evidenciaRepository.findById(id);
            if (evidenciaOpt.isPresent()) {
                Evidencia evidencia = evidenciaOpt.get();
                evidencia.setSemana(semana);
                evidencia.setTitulo(titulo);
                evidencia.setDescripcion(descripcion);

                // Si se adjuntó un nuevo archivo, se reemplaza la URL
                if (archivo != null && !archivo.isEmpty()) {
                    String nombreLimpio = limpiarNombreArchivo(archivo.getOriginalFilename());
                    Path rutaDestino = Paths.get(CARPETA_SUBIDAS).toAbsolutePath().normalize();
                    Files.createDirectories(rutaDestino);

                    Path archivoFinal = rutaDestino.resolve(nombreLimpio);
                    Files.copy(archivo.getInputStream(), archivoFinal, StandardCopyOption.REPLACE_EXISTING);

                    evidencia.setImagenUrl("/evidencias/" + nombreLimpio);
                }

                evidenciaRepository.save(evidencia);
                redirectAttributes.addFlashAttribute("mensajeExito", "Evidencia actualizada correctamente.");
            } else {
                redirectAttributes.addFlashAttribute("mensajeError", "La evidencia con ID " + id + " no existe.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("mensajeError", "Error al actualizar la evidencia: " + e.getMessage());
        }

        return "redirect:/dashboard";
    }

    // Procesar la eliminación de una evidencia
    @PostMapping("/dashboard/eliminar")
    public String eliminarEvidencia(@RequestParam("id") Long id,
                                    HttpSession session,
                                    RedirectAttributes redirectAttributes) {
        Usuario usuario = (Usuario) session.getAttribute("usuarioLogueado");
        if (usuario == null) {
            return "redirect:/login";
        }

        try {
            if (evidenciaRepository.existsById(id)) {
                evidenciaRepository.deleteById(id);
                redirectAttributes.addFlashAttribute("mensajeExito", "Evidencia eliminada correctamente.");
            } else {
                redirectAttributes.addFlashAttribute("mensajeError", "La evidencia a eliminar no existe.");
            }
        } catch (Exception e) {
            e.printStackTrace();
            redirectAttributes.addFlashAttribute("mensajeError", "Error al eliminar: " + e.getMessage());
        }

        return "redirect:/dashboard";
    }

    // Cerrar Sesión
    @GetMapping("/logout")
    public String cerrarSesion(HttpSession session) {
        session.invalidate();
        return "redirect:/";
    }

    // Limpia el nombre del archivo para evitar caracteres problemáticos
    private String limpiarNombreArchivo(String original) {
        if (original == null || original.isEmpty()) {
            return "archivo_" + System.currentTimeMillis();
        }
        return Paths.get(original).getFileName().toString().replaceAll("[\\\\/:*?\"<>|#%]", "_");
    }
}
