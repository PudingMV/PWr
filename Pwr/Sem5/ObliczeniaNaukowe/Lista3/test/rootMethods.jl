# Szymon Stasieńko
# metody wyznaczania pierwiastkow

module rootMethods

    # f: funkcja, a: poczatek przedzialu, b: koniec przedzialu, delta: dokladnosc, epsilon: blad, maxit: maksymalna liczba iteracji
    # zwraca: r: wyznaczone przybliżenie pierwiastka, v: wartosc funkcji w r, it: liczba iteracji, err: kod bledu

    # metoda bisekcji
    function mBisection(f, a::Float64, b::Float64, delta::Float64, epsilon::Float64, maxit::Int)
        u = f(a)
        v = f(b)
        e = b - a
        if sign(u) == sign(v) && f(a) != 0 && f(b) != 0
            return a, u, 0, 2
        end
        for it in 1:maxit
            e = e / 2
            c = a + e
            w = f(c)
            if abs(e) < delta || abs(w) < epsilon
                return c, w, it, 0
            end
            if sign(w) != sign(u)
                b = c
                v = w
            else
                a = c
                u = w
            end
        end
        return a, u, maxit, 1
    end

    # metoda Newtona
    function mstycznych(f, pf, x0::Float64, delta::Float64, epsilon::Float64, maxit::Int)
        v = f(x0)
        if abs(v) < epsilon
            return x0, v, 0, 0
        end
        for it in 1:maxit
            df = pf(x0)
            if abs(df) < 1e-15
                return x0, v, it, 2
            end
            x1 = x0 - v / df
            v = f(x1)
            if abs(x1 - x0) < delta || abs(v) < epsilon
                return x1, v, it, 0
            end
            x0 = x1
        end
        return x0, v, maxit, 1
    end

    # metoda siecznych
    function msiecznych(f, x0::Float64, x1::Float64, delta::Float64, epsilon::Float64, maxit::Int)
        f0 = f(x0)
        f1 = f(x1)
        for k in 1:maxit
            if abs(f0) > abs(f1)
                x0, x1 = x1, x0
                f0, f1 = f1, f0
            end
            den = f1 - f0
            if abs(den) < 1e-15
                return x0, f0, k, 2
            end
            s = (x1 - x0) / den
            x1 = x0
            f1 = f0
            x0 = x0 - f0 * s
            f0 = f(x0)
            if abs(f0) < epsilon || abs(x1 - x0) < delta
                return x0, f0, k, 0
            end
        end
        return x0, f0, maxit, 1
    end

    # metody pamiętające wartości do zadania 5
    function mBisection_hist(f, a::Float64, b::Float64, delta::Float64, epsilon::Float64, maxit::Int)
        xs = Float64[]
        u = f(a)
        v = f(b)
        e = b - a
        if sign(u) == sign(v) && f(a) != 0 && f(b) != 0
            return a, u, 0, 2, xs
        end
        for it in 1:maxit
            e = e / 2
            c = a + e
            w = f(c)
            push!(xs, c)
            if abs(e) < delta || abs(w) < epsilon
                return c, f(c), it, 0, xs
            end
            if sign(w) != sign(u)
                b = c
                v = w
            else
                a = c
                u = w
            end
        end
        return a, u, maxit, 1, xs
    end

    function mstycznych_hist(f, pf, x0::Float64, delta::Float64, epsilon::Float64, maxit::Int)
        xs = Float64[x0]
        v = f(x0)
        if abs(v) < epsilon
            return x0, v, 0, 0, xs
        end
        for it in 1:maxit
            df = pf(x0)
            if abs(df) < 1e-15
                return x0, v, it, 2, xs
            end
            x1 = x0 - v / df
            push!(xs, x1)
            v = f(x1)
            if abs(x1 - x0) < delta || abs(v) < epsilon
                return x1, v, it, 0, xs
            end
            x0 = x1
        end
        return x0, v, maxit, 1, xs
    end

    function msiecznych_hist(f, x0::Float64, x1::Float64, delta::Float64, epsilon::Float64, maxit::Int)
        xs = Float64[x0, x1]
        f0 = f(x0)
        f1 = f(x1)
        for k in 1:maxit
            if abs(f0) > abs(f1)
                x0, x1 = x1, x0
                f0, f1 = f1, f0
            end
            den = f1 - f0
            if abs(den) < 1e-15
                return x0, f0, k, 2, xs
            end
            s = (x1 - x0) / den
            x1 = x0
            f1 = f0
            x0 = x0 - f0 * s
            f0 = f(x0)
            push!(xs, x0)
            if abs(f0) < epsilon || abs(x1 - x0) < delta
                return x0, f0, k, 0, xs
            end
        end
        return x0, f0, maxit, 1, xs
    end

    function mstycznych_wielokr_hist(f, pf, m::Int, x0::Float64, delta::Float64, epsilon::Float64, maxit::Int; dfmin::Float64 = 1e-15)
        xs = Float64[x0]
        v = f(x0)
        if abs(v) <= epsilon
            return x0, v, 0, 0, xs
        end
        for it in 1:maxit
            df = pf(x0)
            if abs(df) <= dfmin
                return x0, v, it, 2, xs
            end
            x1 = x0 - m * v / df
            v = f(x1)
            push!(xs, x1)
            if abs(x1 - x0) <= delta || abs(v) <= epsilon
                return x1, v, it, 0, xs
            end
            x0 = x1
        end
        return x0, v, maxit, 1, xs
    end
    
    # to samo bez historii: zwraca (r, v, it, err)
    function mstycznych_wielokr(f, pf, m::Int, x0::Float64, delta::Float64, epsilon::Float64, maxit::Int; dfmin::Float64 = 1e-15)
        r, v, it, err, _ = mstycznych_wielokr_hist(f, pf, m, x0, delta, epsilon, maxit; dfmin = dfmin)
        return r, v, it, err
    end

end