


# PYTHON : VARIABLES

## FONCTIONS COOL 
```python
date.split('-') #diviser 18-05-1998 en 1 liste [12,05,1998]
```


## 📌 Variables
```python
x = 10        # affectation
x += 2        # incrémentation
type(x)       # type d'une variable
```

## 📌 Listes
```python
lst = [1, 2, 3]
lst[0]         # indexation
lst[-1]        # indexation négative
lst[1:3]       # slicing
lst.append(4)  # ajout fin
lst. insert(1, 5) #ajout à l'indice
lst.pop(2)     # suppression à l'indice
lst.extend([6, 7])  # concaténation
lst.sort()     # tri croissant
lst.sort(reverse=True)  # tri décroissant
```

## 📌 Tuples
```python
t = (1, 2, 3)
x, y, z = t     # unpacking
a, b = 10, 20
a, b = b, a     # échange rapide
```

## 📌 Dictionnaires
```python
d = {"nom": "Alice", "age": 30}
d["age"]            # accès
d["ville"] = "Paris" # ajout
d.pop("nom")        # suppression
```

## 📌 Fonctions utiles
```python
dir(obj)      # liste attributs
help(obj)     # doc de l'objet
print()       # affichage
len(lst)      # taille
range(5)      # itérable 0 à 4
```
# PYTHON : OPERATEURS

```python
## 1. Opérateurs Arithmétiques
+  `+`, `-`, `*`, `/`, `//`, `**`, `%`
## 2. Opérateurs d'Assignation
+  `+=`, `-=`, `*=`, `/=`, `//=`, `**=`, `%=`
x = 5; x += 3  # x = 8
## 3. Comparaison
+ `<`, `<=`, `>`, `>=`, `==`, `!=`
3 < 5, 7 == 7, 4 != 9
## 4. Appartenance
+ `in`, `not in`
3 in [1, 2, 3]       # True
"x" not in "abc"     # True
## 5. Logiques
+ `and`, `or`, `not`
x, y = 3, 5
x < y and y % x == 0
not (y % x == 0)
## 6. Structures de contrôle
if x < 0:
    print("Negatif")
elif x == 0:
    print("Zero")
else:
    print("Positif")
## 7. Assignation conditionnelle
redouble = True if moyenne < 10 else False

```

## PythonBoucles
```python
 ## Slicing inversé
mot[::-1]
## break
for i in l:
    if i == 4:
        print("trouvé")
        break
## range
- `range(n)` → 0 à n-1
- `range(a, b)` → a à b-1
- `range(a, b, p)` → pas de p
## enumerate
for idx, val in enumerate(liste):
    print(idx, val)
## Compréhension de liste
[i**2 for i in range(10)]
["pair" if i % 2 == 0 else "impair" for i in l]
```
## Classes et fonctions 
```bash
import numpy as np #import module total 
form numpy import cos, sin #import de quelques fonctions
```
## Numpy
```python
1) Creation

X = np.zeros(shape = (5, 10))
X = np.ones(shape = (3, 10, 10))
X = np.array([2*i for i in range(10)]) #a partir d'une liste
X = np.array([[24,1.88],[18,1.68],[14,1.65]]) #liste de liste

2) Manipulation

print(X[4, 3]) #si 2 dimensions
X[:3, :3] = 1 #valeur généralisée
np.exp(x), np.log(x), np.sin(x), np.cos(x), np.round(x, decimals =n)
np.unique(col) #nombre d'éléments uniques var catégoricielle
X = np.array([i/100 for i in range(100)]) -> return np.cos(X) #plus puissant que boucle for
X[y == 1] = -1 #avec X et Y des array. Attribut des valeurs conditionnel
X[y == 0] #affiche valeures conditionnelles 
print(X.shape) #dimensions
X_reshaped = X.reshape((2, 5)) #redimensionner (tant que mm nombres elements)
X_3 = np.concatenate([X_1, X_2], axis = 0) #ou axis =1 pour en dessous ou a coté

3) Operations

for i, row in enumerate(M): #seul lignes parcourus (avec M array 2 dimensions), donc row n'est pas une valeures mais une ligne 
M[i, :] = row * i #assignation à une valeure
M.dot(N) #produit matriciel
M + c #avec c constance et M matrice : concpet de BORADCASTING, possible aussi avec Matrice + vecteur
A.mean() #moyenne sur toutes les valeure de A
A.mean(axis=0 ou axis =1) #moyenne sur les lignes ou colonnes
A.sum A.min A.max
print(np.linspace(start = 0.01, stop = 0.15, num = 10)) #créer un np . num n'est pas le pas mais le nombre d'éléments. le pas s'adapte
```

## Pandas et DataFrame
```python

1) Chargement données 

pd.DataFrame(data, index, columns, ...) #input : array numpy, dictionnaire 
pd.read_csv(filepath_or_buffer , sep = ',', header = 0, index_col = 0 ... ) #header : num de lignes qui contient les colonnes
df.head(20), df.tail(10) #10 dernieres
df.columns, df.shape, df.describe
df.dtypes,df.select_dtypes(include=['int64', 'float64']) #types colonnes
df.describe() #résumé stat min max...
df[col].value_counts() #stat repartitions des valeures catégoricielles 
transactions[["cust_id","Qty"]] #DataFrame avec ces 2 colonnes [[]]
df.loc[row] #extraire 1 ou plusieurs lignes 
df.loc[[80712190438, 29258453508], ['Tax', 'total_amt']] 
df.iloc[0:4,0:3] #slicing
df[df[col1]==3], df.loc[df[col1]==3,"col2"] #indexation conditionnelle, peux jouter colonne en variable

2) Nettoyer Données

df.duplicated() #renvoie serie
df.duplicated().sum() #sommes booleen
df.drop_duplicates(subset, keep, inplace) #subset = colonnes pour doublons, keep (on garde la first, last ou aucune (false)?)
df.replace(to_replace= [val1,val2], value=[val3,val4], ...) #remplacer valeurs par d'autres
df.rename(dictionnaire, axis=1) #remplacer noms colonnes , prends en arguments un dictionnaire
df=df.astype(dictionnaire) avec dictionnaire = {'col1':'int', 'col2' :'float'}
df['col1'] = df['col1'].astype('int')
df_lines = df.apply(np.sum, axis = 0)  #sommer sur les lignes (axis =1 pour les colonnes)
transactions['day'] = transactions['tran_date'].apply(lambda date: date.split('-')[0]) #lambda comme fonction mais ok avec apply
transactions.apply(lambda row: row['total_amt'] / row['qty'], axis = 1) #sur toutes les lignes
df.isna().any(axis = 0) #si au moins 1 NaN sur les lignes (oui axis =1)
df.isnull().sum(axis = 1) #on compte sur l'axe y 
df.fillna(0)  #remplace les NaN par 0
df.fillna(df.mean()) #remplace par la moyenne sur cette colonne
transactions['store_type'].mode() #la variables caté la plus utilisées
dropna(axis, how, subset, ..) #how = any (si elle contient au moins une Nan) all (si tous), subset pr choisir colonnes

3) Manipulation données 

df[(df['annee'] == 1979) & (df['surface'] > 60)] #attention aux parenthèses!
df[(df['annee'] > 1900) | (df['quartier'] == 'Père-Lachaise')] #où
print(df[-(df['quartier'] == 'Bercy')]) #Non
pd.concat(objs = [part1,part2], axis = 1) #ajoute en dessous ou des colonnes a droite. N/A si pas meme longueure
df1.merge(right = Vehicule, on = df2, how = 'right') #left, inner, outer
df.set_index(array ou series) #créer index, je peux mettre une colonne en argument aussi
df.reset_index() #remettre colonne classique en index (1,2,3,4)
df.sort_index()
df=df.sort_values(by = ['col1','col2'], ascending = True) #on Trie sur col1 puis en cas d'égalité alors col2
df[df[col1] >0].groupby(col2).agg({"qty" : ["min","max","median"]})
pd.crosstab(col1,col2, normalize = 1) #voir les frequence d'app de paires de modalitées
logs['num'] == logs['num'].shift(1) #chift compare avec ligne d'avant (evite boucle for)
```

## Annotations 
```python
type(a) # lcass str, int,...
def une_fonction(a : str='Hello World') -> str :
    return(a)
print(une_fonction.__annotations__) # {'a' : str, 'return' : None}
```

## décorateurs 
```python

import time 

def temps_execution(fonction):
    def deco(*args,**kwargs):
        heure_debut = time.time()
        a = fonction(*args,**kwargs)
        heure_fin = time.time()
        print(f"la fonction a mis {heure_fin-heure_debut} seconde à s'executer")
        return a
    return deco

puis :

@temps_execution
def importer_csv(*args, **kwargs):
    '''
    Fonction qui permet d'importer un fichier csv dans un DataFrame pandas.
    '''
    return pd.read_csv(*args, **kwargs)

importer_csv('country_vaccinations.csv') #ca va marche 

@lru_cache() #décorateurs qui garde en cache 

```

## Multithreading/Multiprocessing
#GIL, I/O bound (multithreading), CPU bound (multiprocessing)
```python
1) multithreading
from threading import Thread
th1=Thread(target=sleep_3)
th2=Thread(target=sleep_2) # Deuxième thread avec la fonction sleep_2 
t1=time.time() # On démarre la mesure du temps
th1.start()      # On démarre le thread 1
th2.start()      # On démarre le thread 2
th1.join()       # On s'assure de la complétion du thread 1
th2.join()       # On s'assure de la complétion du thread 2
t2=time.time() # On arrête la mesure du temps

1) multiprocessing 

import multiprocessing
from multiprocessing import Pool
pool = Pool(4) # On crée les processus
# On répartit l'exécution entre les coeurs
resultat = pool.map(calcul_lourd,[range(1000000),range(5000000),range(4000000),range(7000000)])

```
## asynchronisme
#Appels API
```python
import asyncio
async def name_async():
    await asyncio.sleep(10)
```

## Leet Code
```python
https://leetcode.com/problems/second-highest-salary/

def second_highest_salary(employee: pd.DataFrame) -> pd.DataFrame:
    employee.drop_duplicates(subset=["salary"],inplace = True)
    employee.sort_values(by = ["salary"], ascending = False, inplace = True)
    second_highest = []
    if employee.shape[0] < 2:
        second_highest=[None]
    else:
        second_highest.append(employee["salary"].iloc[1])
    
    return pd.DataFrame({"SecondHighestSalary" : second_highest})

https://leetcode.com/problems/consecutive-numbers/

def consecutive_numbers(logs: pd.DataFrame) -> pd.DataFrame:
    logs = logs.sort_values("id").reset_index(drop=True)
    
    mask = (
        (logs['num'] == logs['num'].shift(-1)) & 
        (logs['num'] == logs['num'].shift(-2))
    )
    
    result = logs[mask]["num"].drop_duplicates().reset_index(drop=True)
    
    return pd.DataFrame({"ConsecutiveNums": result})


OU 

def consecutive_numbers(logs: pd.DataFrame) -> pd.DataFrame:
    logs = logs[(logs['num'] == logs['num'].shift(1)) & 
    (logs['num'].shift(1) == logs['num'].shift(2)) ]
    logs = logs["num"].drop_duplicates().iloc[:]

    return pd.DataFrame({"ConsecutiveNums" : logs })

```

