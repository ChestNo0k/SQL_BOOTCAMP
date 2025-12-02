-- ex08

CREATE OR REPLACE FUNCTION fnc_fibonacci(pstop INTEGER DEFAULT 10)
RETURNS TABLE (fibonacci_number INTEGER) AS $$
DECLARE
    fib_prev INTEGER := 0;
    fib_curr INTEGER := 1;
    fib_next INTEGER;
BEGIN
    IF pstop > 0 THEN
        fibonacci_number := fib_prev;
        RETURN NEXT;
    END IF;
    
    IF pstop > 1 THEN
        fibonacci_number := fib_curr;
        RETURN NEXT;
    END IF;
    
    LOOP
        fib_next := fib_prev + fib_curr;
        
        EXIT WHEN fib_next >= pstop;
        
        fibonacci_number := fib_next;
        RETURN NEXT;
        
        fib_prev := fib_curr;
        fib_curr := fib_next;
    END LOOP;
    
    RETURN;
END;
$$ LANGUAGE plpgsql;

SELECT * FROM fnc_fibonacci(100);

SELECT * FROM fnc_fibonacci();
