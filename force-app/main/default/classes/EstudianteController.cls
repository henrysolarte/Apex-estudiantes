public class EstudianteController {
    public String nombre {get; set;}
    public String apellido {get; set;}
    public String materia {get; set;}
    public String curso {get; set;}
    public String estudianteId {get; set;}
    public List<Estudiante__c> estudiantes {get; set;}
    
    public EstudianteController() {
        cargarEstudiantes();
    }
    
    public void cargarEstudiantes() {
        estudiantes = [SELECT Id, Name, Nombre__c, Apellido__c, Materia__c, Curso__c 
                      FROM Estudiante__c 
                      ORDER BY Apellido__c];
    }
    
    public void agregarEstudiante() {
        try {
            Estudiante__c nuevoEstudiante = new Estudiante__c();
            nuevoEstudiante.Name = nombre + ' ' + apellido;
            nuevoEstudiante.Nombre__c = nombre;
            nuevoEstudiante.Apellido__c = apellido;
            nuevoEstudiante.Materia__c = materia;
            nuevoEstudiante.Curso__c = curso;
            insert nuevoEstudiante;
            
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Estudiante agregado correctamente'));
            limpiarCampos();
            cargarEstudiantes();
        } catch (Exception e) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Error: ' + e.getMessage()));
        }
    }
    
  public void eliminarEstudiante() {
    try {
        if (estudianteId != null && estudianteId != '') {
            List<Estudiante__c> estudiantes = [SELECT Id FROM Estudiante__c WHERE Id = :estudianteId LIMIT 1];
            if (!estudiantes.isEmpty()) {
                delete estudiantes[0];
                ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Estudiante eliminado correctamente'));
                limpiarCampos();
                cargarEstudiantes();
            }
        }
    } catch (Exception e) {
        ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Error: ' + e.getMessage()));
    }
}
    
    public void editarEstudiante() {
        Estudiante__c estudiante = [SELECT Id, Nombre__c, Apellido__c, Materia__c, Curso__c 
                                   FROM Estudiante__c 
                                   WHERE Id = :estudianteId];
        nombre = estudiante.Nombre__c;
        apellido = estudiante.Apellido__c;
        materia = estudiante.Materia__c;
        curso = estudiante.Curso__c;
    }
    
    public void actualizarEstudiante() {
        try {
            Estudiante__c estudiante = [SELECT Id FROM Estudiante__c WHERE Id = :estudianteId];
            estudiante.Name = nombre + ' ' + apellido;
            estudiante.Nombre__c = nombre;
            estudiante.Apellido__c = apellido;
            estudiante.Materia__c = materia;
            estudiante.Curso__c = curso;
            update estudiante;
            
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.CONFIRM, 'Estudiante actualizado correctamente'));
            limpiarCampos();
            cargarEstudiantes();
        } catch (Exception e) {
            ApexPages.addMessage(new ApexPages.Message(ApexPages.Severity.ERROR, 'Error: ' + e.getMessage()));
        }
    }
    
    public void limpiarCampos() {
        nombre = '';
        apellido = '';
        materia = '';
        curso = '';
        estudianteId = '';
    }
}