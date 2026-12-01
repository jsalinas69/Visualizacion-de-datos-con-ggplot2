#------------------------------------------------#
#       VISUALIZACIÓN DE DATOS CON GGPLOT2       # 
#  6. Mostrando varios gráficos en una pantalla  #
#          Mg. Jesús Salinas Flores              # 
#          jsalinas@lamolina.edu.pe              #
#------------------------------------------------#

rm(list = ls())  # Para limpiar el Workspace
graphics.off()   # Para eliminar los gráficos existentes
cat("\014")      # Para eliminar la consola
setwd(dirname(rstudioapi::getActiveDocumentContext()$path)) # Para direccionar el directorio de trabajo
getwd()

options(digits = 8)     # Para configurar el número de dígitos
options(scipen = 999)   # Para eliminar la notación científica

# Paquetes ----------------------------------------------------- 
library(pacman) # Package Manager
p_load(foreign, ggplot2) 
# La función p_load() instala el paquete si no está instalado
# y luego carga el paquete 

# Lectura de datos --------------------------------------------- 
library(foreign)
datos <- read.spss("Riesgo_morosidad.sav", 
                   use.value.labels = T,  
                   to.data.frame = TRUE)
attr(datos, "variable.labels") <- NULL   
# attr() elimina las variables labels de cada columna

str(datos)

mean(datos$edad)

attach(datos)  
# attach() permite romper el vínculo entre los datos y las 
# variables. Evitar estar usando datos$

# Para mostrar varias gráficas en una sola pantalla se pueden
# usar los paquetes patchwork, cowplot, ggpubr, gridExtra, entre
# otros
# Para ello, se debe asignar el gráfico a un objeto

a <- ggplot(datos) + aes(x = tiporenta, fill = morosidad) +
  geom_bar(position = "stack") + # position = position_stack()
  theme_bw() +
  labs(title = "Situación de la Morosidad según el Tipo de Renta",
       x = "Tipo de Renta",
       y = "Frecuencia",
       fill = "Situación")  +
  scale_fill_manual(values = c("darkolivegreen3", "firebrick2"))
a

library(scales)
b <- ggplot(datos) + aes(dpto, fill = morosidad) +
  geom_bar(position = "fill") +
  labs(title = "% de morosos y de no morosos por departamento",
       x = "Departamentos", y = "%", fill = "Situación") +
  scale_fill_manual(values = c("darkolivegreen3", "firebrick2")) +
  scale_y_continuous(labels = scales::percent_format(),
                     breaks = seq(0, 1, 0.1))

b

c <- ggplot(datos) + aes(x = tiporenta, fill = morosidad) +
  geom_bar(position = "dodge") + # position = position_dodge()
  theme_bw() +
  labs(title = "Situación de la Morosidad según el Tipo de Renta",
       x = "Tipo de Renta",
       y = "Frecuencia")  +
  scale_fill_manual(values = c("darkolivegreen3", "firebrick2"))
c

library(patchwork) # Otros paquetes: cowplot, ggpubr, gridExtra
a + b + c
a + b + c + plot_layout(ncol = 1)
a + b + c + plot_layout(nrow = 1)

a / b / c
(a + b) / c
(a + b) / (c + plot_spacer())
a | (b / c)
(a / plot_spacer()) | (b / c)

library(cowplot)
plot_grid(a, b, c, ncol = 2)
plot_grid(a, b, c, nrow = 3)

library(gridExtra)
grid.arrange(a,
             arrangeGrob(b, c, ncol = 1),
             ncol = 2,
             widths = c(1, 1))

library(ggpubr)
ggarrange(a, ggarrange(b, c, ncol = 1),
          ncol = 2,
          widths = c(1, 1))
