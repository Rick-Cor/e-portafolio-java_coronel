package com.portafolio.evidencias.config;

import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.multipart.MaxUploadSizeExceededException;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@ControllerAdvice
public class GlobalUploadExceptionHandler {

    @ExceptionHandler(MaxUploadSizeExceededException.class)
    public String manejarArchivoDemasiadoGrande(MaxUploadSizeExceededException ex,
                                                 RedirectAttributes redirectAttributes) {
        redirectAttributes.addFlashAttribute(
                "mensajeError",
                "El archivo seleccionado supera el tamaño máximo permitido (máx. 4 MB para foto/icono y 150 MB para evidencias)."
        );
        return "redirect:/dashboard";
    }
}
