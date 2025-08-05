# 🧠 Mémo POO & Classes Python

```python
# 🔸 Classes & Objets
class Vehicule:
    def __init__(self, seats, passengers=[]):
        self.seats = seats
        self.passengers = passengers
    def print_passengers(self):
        for p in self.passengers:
            print(p)
    def add(self, name):
        self.passengers.append(name)

# 🔸 Héritage
class Moto(Vehicule):
    def __init__(self, passengers, brand):
        self.seats = 2
        self.passengers = passengers
        self.brand = brand
    def add(self, name):
        if len(self.passengers) < self.seats:
            self.passengers.append(name)
        else:
            print("Le véhicule est rempli")

# 🔸 Méthodes spéciales (__str__, __lt__, __gt__)
import numpy as np
class Complexe:
    def __init__(self, a=0, b=0):
        self.re = a
        self.im = b
    def __str__(self):
        if self.im < 0:
            return f"{self.re}{self.im}i"
        elif self.im == 0:
            return f"{self.re}"
        else:
            return f"{self.re}+{self.im}i"
    def mod(self):
        return np.sqrt(self.re**2 + self.im**2)
    def __lt__(self, other):
        return self.mod() < other.mod()
    def __gt__(self, other):
        return self.mod() > other.mod()

# 🔸 Méthodes list
liste = [1, 2, 3]
liste.reverse()
liste.insert(1, 99)
liste.sort()

# 🔸 Pandas DataFrame
import pandas as pd
liste_4 = [1, 5, 45, 42, None, 123, 4213, None, 213]
df1 = pd.DataFrame(data=liste_4)
df2 = df1.dropna()

def divise2(x):
    return x / 2

df3 = df2.apply(divise2)

# 🔸 Outils d'exploration
dir(object)   # Liste méthodes/attributs
help(object)  # Documentation
```