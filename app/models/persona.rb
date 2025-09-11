class Persona < ApplicationRecord
  validates :dni, presence: { message: "no puede estar vacío" },
                  numericality: { only_integer: true, message: "debe ser un número" },
                  length: { is: 8, message: "debe tener exactamente 8 dígitos" }

  validates :nombre, presence: { message: "no puede estar vacío" },
                     length: { minimum: 3, maximum: 15, message: "debe tener entre 3 y 15 caracteres" }

  validates :apellido, presence: { message: "no puede estar vacío" },
                       length: { minimum: 4, maximum: 20, message: "debe tener entre 4 y 20 caracteres" }

  def edad
    return nil unless fecha_nacimiento
    hoy = Date.today
    edad = hoy.year - fecha_nacimiento.year
    edad -= 1 if hoy < fecha_nacimiento + edad.years
    edad
  end

  def self.promedio_edad
    all.map(&:edad).compact.sum / all.map(&:edad).compact.size.to_f
  end
end
