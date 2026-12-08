'''funckje ,type hints ,zasieg widocznosci zmiennych ,funckje lambda'''

#funkcje 
# parametry - nazwy zmiennych przekazywane do funkcji ; argument wartość przy wywołaniu funkcji
def funkcja1(parametr1, parametr2): # to są parametry pozycyjne ; przekazywane po przecinku
    funkcja = parametr1 + parametr2 
    return funkcja

# parametry pozycyjne nazwane - przekazywane po nazwie , wywołanie funkcji z nazwami parametrów, nie trfzeba patrzeć na kolejność
# parametry domyślne - jeśli nie przekażemy wartości to zostanie użyta wartość domyślna
def funkcja2(parametr1, parametr2=5):
    funkcja = parametr1 + parametr2 
    return funkcja
    # parametr2 ma wartość mozna wtedy wywołać funkcję tylko z jednym parametrem ; 
# jak damy dwie domyslnie to mozemy wywołać funkcję bez żadnego parametru albo z jednym lub dwoma parametrami

# *args - variable number of positional arguments - przekazuje dowolną liczbę argumentów pozycyjnych do funkcji
def funkcja3(*args):
    funkcja = sum(args) # sumuje wszystkie argumenty przekazane do funkcji
    return funkcja

# *kwargs - variable number of keyword arguments - przekazuje dowolną liczbę argumentów nazwanych do funkcji
def funkcja4(**kwargs):
    funkcja = sum(kwargs.values()) # sumuje wszystkie argumenty przekazane do funkcji
    return funkcja
# separator / - przed nim musza pozycyjne argumenty 
def funkcja5(parametr1, parametr2, /, parametr3, parametr4):
    funkcja = parametr1 + parametr2 + parametr3 + parametr4
    return funkcja

# seprator * -  po nim mogą być tylko nazwane argumenty
def funkcja6(parametr1, parametr2, *, parametr3, parametr4):
    funkcja = parametr1 + parametr2 + parametr3 + parametr4
    return funkcja
# type hints - mechanizm jawnego określenia typów danych dla parametrów funkcji i wartości zwracanej przez funkcję
def funkcja7(parametr1: int, parametr2: int) -> int: # spodziewa się 2 intów i zwraca int
    funkcja = parametr1 + parametr2
    return funkcja
# typy generyczne - mechanizm pozwalający na definiowanie funkcji i klas, które mogą działać z różnymi typami danychs


x=10
# Zasieg widoczności zmiennych - określa, które zmienne są dostępne w danym kontekście
# Local - loaklane, widoczne np tylko w funkcji, w której zostały zdefiniowane
# Global - w głownym module programu np. x=10, widoczne w całym module programu, zdefiniowane poza funkcją zeby ją zmodyfikować w
# funkcji trzeba użyć słowa kluczowego global
# Enclosing - funkcja zagnieżdżona, widoczna w funkcji zewnętrznej, ale nie w funkcji globalnej , trzeba w funkcji wewnętrznej użyć słowa kluczowego nonlocal
# Built-in - wbudowane w Pythonie funkcje i zmienne, które są dostępne w każdym kontekście

# funkcja lambda - funkcja anonimowa, która może być zdefiniowana w jednej linii kodu, nie ma nazwy, może przyjmować dowolną liczbę argumentów, ale może zawierać tylko jedno wyrażenie
funkcja_lambda = lambda x, y: x + y


#dekorator - @dekorator - funkcja, która przyjmuje inną funkcję jako argument i zwraca nową funkcję, która rozszerza lub modyfikuje zachowanie oryginalnej funkcji
# przydatne do np. timerow
def dekorator(func):
    def wrapper(*args, **kwargs):
        print("Przed wywołaniem funkcji")
        result = func(*args, **kwargs)
        print("Po wywołaniu funkcji")
        return result
    return wrapper

@dekorator
def funkcja_do_dekorowania():
    print("Funkcja do dekorowania")

# generator - funkcja, która zwraca iterator, który generuje wartości na żądanie, zamiast zwracać wszystkie wartości naraz, 
# pamieta stan wewnętrzny i może być wznawiany w dowolnym momencie, używa słowa kluczowego yield zamiast return
# metodyka TDD

def main():
    print(funkcja1(1, 2)) # wywołanie funkcji z dwoma argumentami
    print(funkcja2(1)) # wywołanie funkcji z jednym argumentem
    print(funkcja2(1, 2)) # wywołanie funkcji z dwoma argumentami
    print(funkcja3(1, 2, 3, 4, 5)) # wywołanie funkcji z pięcioma argumentami
    print(funkcja4(a=1, b=2, c=3)) # wywołanie funkcji z trzema argumentami nazwanymi
    print(funkcja5(1, 2, 3, 4)) # wywołanie funkcji z czterema argumentami
    print(funkcja6(1, 2, parametr3=3, parametr4=4)) # wywołanie funkcji z czterema argumentami
    funkcja_do_dekorowania()
    print(funkcja7(1, 2)) # wywołanie funkcji z dwoma argumentami

if __name__ == "__main__":
    main()
