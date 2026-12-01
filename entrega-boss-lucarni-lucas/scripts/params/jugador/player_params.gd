extends Resource
class_name PlayerParams

@export_group("General")
@export_range(0.1, 1, 0.05) var anim_perspectiva: float = 0.45

@export_group("Cuerpo")
@export_subgroup("Vida")
@export var vida_max: int = 20
@export_range(0, 3, 0.05, "suffix:s") var invulnerabilidad: float = 1.0
@export_range(1, 30, 1, "suffix:Hz") var parpadeo_frecuencia: float = 12.0
@export var piedad_vida: int = 5
@export var piedad_dano: int = 1
@export_subgroup("Empuje")
@export_range(0, 10000, 50, "suffix:px/s²") var empuje_frenado: float = 2400.0
@export_subgroup("Vibración")
@export_range(0, 1, 0.05) var vibracion_golpe: float = 0.25
@export_range(0, 1, 0.01, "suffix:s") var vibracion_duracion: float = 0.12
@export_subgroup("Curación")
@export var curacion_cada_muertes: int = 20
@export var curacion_cantidad: int = 5
@export_range(0, 1, 0.05) var curacion_umbral_vida_baja: float = 0.5
@export var curacion_multiplicador_vida_baja: int = 2
@export_subgroup("Blindaje")
@export var blindaje_cada_combo: int = 5
@export var blindaje_por_racha: int = 0
@export var blindaje_max: int = 0
@export_subgroup("Tamaño")
@export_range(0, 200, 1, "suffix:px") var alto_cuerpo: float = 64.0
@export_subgroup("Deformación")
@export var anim_estiramiento_factor: float = 0.00053
@export_range(1, 2, 0.05) var anim_estiramiento_max: float = 1.15
@export var anim_aterrizaje_escala := Vector2(1.3, 0.75)
@export_range(0, 0.5, 0.01, "suffix:s") var anim_aterrizaje_ida: float = 0.08
@export_range(0, 0.7, 0.01, "suffix:s") var anim_aterrizaje_vuelta: float = 0.49

@export_group("Caminar")
@export_range(0, 1000, 1, "suffix:px/s") var velocidad: float = 337.0
@export var anim_paso_escala := Vector2(1.025, 0.96)
@export_range(1, 200, 1, "suffix:px") var anim_paso_distancia: float = 48.0

@export_group("Salto")
@export_range(0, 3000, 1, "suffix:px/s") var fuerza_salto: float = 975.0
@export_range(0, 10000, 0.5, "suffix:px/s²") var gravedad: float = 2812.5
@export_range(0, 0.3, 0.01, "suffix:s") var salto_buffer: float = 0.13

@export_group("Encadenar")
@export_range(0, 0.3, 0.01, "suffix:s") var buffer_verbos: float = 0.13

@export_group("Slash")
@export_subgroup("Golpe")
@export var slash_dano: int = 1
@export_range(0, 1, 0.01, "suffix:s") var slash_duracion: float = 0.2
@export_range(0, 2, 0.01, "suffix:s") var slash_cooldown: float = 0.4
@export_range(0, 2000, 10, "suffix:px/s") var slash_empuje: float = 850.0
@export_subgroup("Forma")
@export_range(0, 200, 5, "suffix:px") var slash_alcance: float = 90.0
@export_range(0, 360, 5, "suffix:°") var slash_arco: float = 120.0
@export_subgroup("Efecto")
@export_range(0, 200, 5, "suffix:px") var slash_radio_efecto: float = 60.0
@export_range(0, 0.5, 0.01, "suffix:s") var slash_estela_desvanecer: float = 0.16

@export_group("Ground pound")
@export_subgroup("Caída")
@export_range(0, 300, 5, "suffix:px") var gp_altura_minima: float = 80.0
@export_range(0, 0.5, 0.01, "suffix:s") var gp_anticipacion: float = 0.29
@export_range(0, 5000, 50, "suffix:px/s") var gp_velocidad: float = 1500.0
@export_subgroup("Impacto")
@export var gp_dano: int = 2
@export_range(0, 300, 5, "suffix:px") var gp_radio_impacto: float = 100.0
@export var gp_radio_explosion: float = 0.0
@export_range(0, 200, 5, "suffix:px") var gp_radio_por_dive: float = 0.0
@export_range(0, 0.5, 0.01, "suffix:s") var gp_salto_ventana: float = 0.0
@export_range(0, 500, 1) var gp_salto_recarga: float = 0.0
@export_range(0.03, 0.3, 0.01, "suffix:s") var gp_impacto_duracion: float = 0.09
@export_range(0, 1, 0.01, "suffix:s") var gp_proteccion: float = 0.2
@export_range(0, 2000, 10, "suffix:px/s") var gp_empuje: float = 850.0
@export_subgroup("Réplica")
@export var gp_replicas: int = 0
@export_range(0, 3, 0.05) var gp_replica_distancia: float = 1.7
@export_range(0, 0.5, 0.01, "suffix:s") var gp_replica_retraso: float = 0.08
@export_subgroup("Géiser")
@export var gp_geiser_gotas: int = 0
@export_range(0, 400, 1, "suffix:px") var gp_geiser_altura: float = 212.0
@export_range(0, 1, 0.05) var gp_geiser_altura_min: float = 0.35
@export_range(0, 2, 0.05) var gp_geiser_zona: float = 1.0
@export_range(0, 10000, 10, "suffix:px/s²") var gp_geiser_gravedad: float = 1800.0
@export var gp_geiser_dano: int = 1
@export_subgroup("Energía")
@export_range(1, 500, 1) var gp_energia_max: float = 300.0
@export_range(0, 500, 1) var gp_energia_min: float = 250.0
@export_range(0, 1, 0.05) var gp_costo: float = 1.0
@export_range(0, 500, 1, "suffix:/s") var gp_recarga_aire: float = 50.0
@export_range(0, 500, 1) var gp_recarga_dive: float = 25.0
@export_range(0, 500, 1) var gp_recarga_rebote: float = 100.0
@export_range(0, 1, 0.05) var gp_empuje_min: float = 0.1
@export_range(0, 1, 0.05) var gp_radio_min: float = 0.1
@export_subgroup("Animación")
@export var anim_gp_anticipo_escala := Vector2(1.25, 0.8)
@export_range(0, 0.5, 0.01, "suffix:s") var anim_gp_anticipo_vuelta: float = 0.07
@export var anim_gp_impacto_escala := Vector2(1.6, 0.55)
@export_range(0, 0.5, 0.01, "suffix:s") var anim_gp_impacto_ida: float = 0.07
@export_range(0, 1.2, 0.01, "suffix:s") var anim_gp_impacto_vuelta: float = 0.4
@export_range(0, 1, 0.05) var anim_gp_fatiga_desaturacion: float = 0.7
@export_range(0, 1, 0.05) var anim_gp_fatiga_brillo: float = 0.35
@export_range(0, 1, 0.01, "suffix:s") var anim_gp_destello: float = 0.2

@export_group("Dive")
@export_range(0, 3000, 1, "suffix:px/s") var dive_velocidad: float = 700.0
@export_range(0, 2000, 1, "suffix:px/s") var dive_impulso_vertical: float = 400.0
@export_range(0, 1, 0.05) var dive_escala_gravedad: float = 1.0
@export var dive_cargas_max: int = 4

@export_group("Boomerang")
@export_subgroup("Lanzamiento")
@export_range(0, 1, 0.01, "suffix:s") var throw_duracion: float = 0.31
@export_range(0, 1, 0.05) var throw_factor_velocidad: float = 0.15
@export_range(0, 1, 0.05) var throw_escala_gravedad: float = 0.0
@export_subgroup("Vuelo")
@export_range(0, 3000, 10, "suffix:px/s") var boomerang_velocidad: float = 900.0
@export_range(0, 1000, 10, "suffix:px") var boomerang_distancia: float = 190.0
@export_range(0, 5, 0.1, "suffix:s") var boomerang_duracion: float = 1.6
@export_range(0, 3000, 10, "suffix:px/s") var boomerang_velocidad_vuelta: float = 1050.0
@export_subgroup("Rebote")
@export_range(0, 4000, 1, "suffix:px/s") var vault_fuerza: float = 975.0
@export_range(0, 200, 5, "suffix:px") var boomerang_alto: float = 24.0
@export var boomerang_rebotes_max: int = 1
@export var anim_rebote_escala := Vector2(0.7, 1.4)
@export_range(0, 0.5, 0.01, "suffix:s") var anim_rebote_ida: float = 0.07
@export_range(0, 0.5, 0.01, "suffix:s") var anim_rebote_vuelta: float = 0.27
@export_subgroup("Empuje")
@export_range(0, 2000, 10, "suffix:px/s") var boomerang_empuje: float = 400.0
@export_range(0, 200, 5, "suffix:px") var boomerang_radio_empuje: float = 35.0
@export_subgroup("Filo")
@export var boomerang_dano: int = 0
@export_range(0, 2000, 10, "suffix:px/s") var boomerang_filo_empuje: float = 400.0
@export_range(0, 200, 5, "suffix:px") var boomerang_radio_dano: float = 35.0
@export_subgroup("Salpicadura")
@export var boomerang_salpicadura_bolitas: int = 0
@export_range(0, 3000, 10, "suffix:px/s") var boomerang_salpicadura_velocidad: float = 900.0
@export_range(0, 1000, 10, "suffix:px") var boomerang_salpicadura_alcance: float = 300.0
@export_range(0, 100, 1, "suffix:px") var boomerang_salpicadura_altura: float = 32.0
@export var boomerang_salpicadura_dano: int = 1
@export_subgroup("Llovizna")
@export_range(0, 2, 0.05, "suffix:s") var boomerang_llovizna_intervalo: float = 0.2
@export_range(0, 400, 5, "suffix:px") var boomerang_llovizna_altura_min: float = 80.0
@export_range(0, 10000, 10, "suffix:px/s²") var boomerang_llovizna_gravedad: float = 1800.0
@export var boomerang_llovizna_dano: int = 1
@export_subgroup("Rayo")
@export var boomerang_rayo_saltos: int = 0
@export_range(0, 30, 0.5, "suffix:s") var boomerang_rayo_recarga: float = 5.0
@export_range(0, 1000, 10, "suffix:px") var boomerang_rayo_alcance: float = 220.0
@export var boomerang_rayo_dano: int = 1

@export_group("Gran calibre")
@export_range(0.5, 3, 0.05) var escala_proyectiles: float = 1.0

@export_group("Diamantes")
@export var diamantes_cantidad: int = 0
@export_range(0, 300, 5, "suffix:px") var diamantes_radio: float = 50.0
@export_range(0, 3, 0.05) var diamantes_vueltas: float = 0.4
@export_range(0, 100, 1, "suffix:px") var diamantes_radio_golpe: float = 16.0
@export var diamantes_dano: int = 1
@export_range(0.05, 2, 0.05, "suffix:s") var diamantes_intervalo: float = 0.8
@export_range(0, 2000, 10, "suffix:px/s") var diamantes_empuje: float = 450.0

@export_group("Rechazo")
@export_range(0, 1000, 10, "suffix:px") var rechazo_radio: float = 300.0
@export_range(0, 3000, 10, "suffix:px/s") var rechazo_empuje: float = 850.0
@export_range(0, 1, 0.05) var rechazo_velocidad: float = 0.5
@export_range(0, 10, 0.25, "suffix:s") var rechazo_duracion: float = 2.0
@export_range(0, 30, 0.5, "suffix:s") var rechazo_recarga: float = 5.0

@export_group("Tiara")
@export_range(0, 60, 0.5, "suffix:s") var tiara_recarga: float = 15.0

@export_group("Rompe pisos")
@export_range(0, 10, 0.25, "suffix:s") var rompe_pisos_duracion: float = 2.0
@export_range(0, 1, 0.05) var rompe_pisos_velocidad: float = 0.7
@export_range(0, 2, 0.05, "suffix:s") var rompe_pisos_rastro: float = 0.25
@export_range(0, 3, 0.05) var rompe_pisos_escala: float = 1.0

@export_group("Tiempo muerto")
@export var freno_combo_min: int = 5
@export var freno_combo_max: int = 50
@export_range(0, 1, 0.01) var freno_min: float = 0.15
@export_range(0, 1, 0.01) var freno_max: float = 0.6
@export_range(0, 0.1, 0.001) var freno_paso_inicial: float = 0.005
@export_range(0, 0.1, 0.001) var freno_paso_final: float = 0.02
@export_range(0, 10, 0.25, "suffix:s") var freno_duracion: float = 3.0
@export_range(0, 1, 0.01) var freno_jefe: float = 1.0 / 3.0

@export_group("Santas manzanas")
@export_range(0, 60, 0.5, "suffix:s") var manzanas_cada_min: float = 6.0
@export_range(0, 60, 0.5, "suffix:s") var manzanas_cada_max: float = 10.0
@export_range(0, 1, 0.01) var manzanas_chance_verde: float = 0.58
@export var manzanas_curacion: int = 2
@export var manzanas_dano: int = 2
@export_range(0, 2000, 1, "suffix:px/s") var manzanas_velocidad: float = 342.0
@export_range(0, 200, 1, "suffix:px") var manzanas_altura: float = 28.0
@export_range(0, 200, 1, "suffix:px") var manzanas_alto: float = 50.0
@export_range(0, 200, 1, "suffix:px") var manzanas_radio: float = 26.0

@export_group("Wombo combo")
@export var wombo_cada_combo: int = 5
@export var wombo_combo_max: int = 250
@export var wombo_dano: int = 2
@export_range(0, 400, 1, "suffix:px") var wombo_radio: float = 85.0
@export_range(0, 1000, 5, "suffix:px") var wombo_dispersion: float = 200.0
@export var wombo_precisas: int = 1
@export_range(0, 600, 5, "suffix:px") var wombo_distancia_minima: float = 170.0
@export var wombo_tandas: int = 3
@export_range(0, 1, 0.01, "suffix:s") var wombo_entre_tandas: float = 0.1
@export_range(0, 2, 0.05, "suffix:s") var wombo_caida: float = 0.45
@export_range(0, 3, 0.05, "suffix:s") var wombo_mecha: float = 0.6
@export_range(0, 1, 0.01, "suffix:s") var wombo_variacion_mecha: float = 0.1
@export_range(0, 2000, 10, "suffix:px/s") var wombo_empuje: float = 300.0
