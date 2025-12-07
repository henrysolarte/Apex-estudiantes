public class CalcSimple {
    
    public static Decimal sumar(Decimal n1, Decimal n2) {
        return n1 + n2;
    }
    
    public static Decimal restar(Decimal n1, Decimal n2) {
        return n1 - n2;
    }
    
    public static Decimal multiplicar(Decimal n1, Decimal n2) {
        return n1 * n2;
    }
    
    public static Decimal dividir(Decimal n1, Decimal n2) {
        if (n2 == 0) {
            throw new CalcException('Error: No se puede dividir entre cero');
        }
        return n1 / n2;
    }
    
    public class CalcException extends Exception {}
}