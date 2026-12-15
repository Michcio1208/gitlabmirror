first=[1,2,3,4,5]
second=[]
second=first
second[1]=5
print("Referencja do listy:",first,second) ## nie tworzy kopii tylko referencje do tej samej listy, więc zmiana w second wpływa na first

second=first.copy() ## tworzy kopie listy, więc zmiana w second nie wpływa na first
second[1]=17
print("Kopia listy:",first,second)

# w listach bardzo słabo jest dodawanie elementów na początek , bo trzeba przesuwać wszystkie elementy w liście, więc lepiej używać np. deque z kolekcji
#zlozonosc
# jak musimy cos takiego robic to nie uzywamy list , lepiej np krotki

#operacja wyciania 
print("Wyciąganie elementów:",first[1:3]) ## wycina elementy od 1 do 3 (nie wliczając 3)
print("Wyciąganie elementów:",second[:4]) ## wycina elementy do 4 (nie wliczając 4)
print("Wyciąganie elementów co 2:",second[:5:2]) ## wycina elementy do 5 co drugi element

# tablice hashujace np slownik- nie szukamy po indexie tylko po jakims kluczu - wartosc ; ale ten klucz musi byc niezmienny
colors={"red":"czerwony","green":"zielony","blue":"niebieski"}
print("Kolory:",colors)
print("Kolor czerwony to:",colors["red"])
colors["yellow"]="zolty" ## dodawanie elementu do slownika
print("Kolory po dodaniu żółtego:",colors)
# są listy składane i słowniki skladane ale nie ma składanych tupli -są one niezmienne
# zbiory - set nie są duplikatami i nie są uporządkowane ; nie ma w nich dupliaktów ; mozna nimi usuwac duplikaty z listy np
text="ala ma ala kota ma kota"
text_set=set(text.split())
print("Zbiór słów:",text_set)
# bajty wszysko co tam wpiszemy bedzie traktowane jako liczba 0-255 ; mozna je konwertowac na stringi i odwrotnie
# moduly pakiety i biblioteki - moduł to plik z kodem w pythonie, pakiet to katalog z modułami i plikiem __init__.py, biblioteka to zbiór pakietów i modułów
# import nazwa_modulu - importuje moduł i można korzystać z jego funkcji i zmiennych
# import pakiet.nazwa_modulu - importuje moduł z pakietu i można korzystać z jego funkcji i zmiennych
import matplotlib.pyplot as plt
import numpy as np

plt.plot(np.arange(0,10,0.1),np.sin(np.arange(0,10,0.1)))
plt.show()