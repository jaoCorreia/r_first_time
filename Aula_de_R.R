#Vamos aprender R


#Atribuição de objetos
x<-10
x 
print(x)
y<-sum(2,9)
print(y)

#Tipo de Dados: numerico
x<-123.5
x 
class(x)
is.numeric(x)

#Tipo de Dados: character  
y<-"Tecnologia, Gestão e Sustentabilidade"
y

#Tipo de Dados: vetor 
vetor <- c(1,2,3,4,5)
vetor
vetor+1
vetor[5]

vetor_new <- vetor +1
vetor_new
vetor+vetor_new
vetor_new[vetor_new > 3]

c("Brasil, Paraguai, Argentina, Uruguai") -> mercosul
mercosul
length(mercosul)


#Tipagem dinamica ?
t = 1
t
t = "2"
t

#R como calculadora
multi <- function(a,b){
  return (a*b)
}

multi(1,2)

divi <- function(a,b){
  return (a/b)
}

divi(4,2)

calcMedia <- function(x){
  if (!is.vector(x) ) return (0)
  return (sum(x)/length(x))
}
calcMedia(vetor)
mean(vetor)



#Criando grafico 
x <- c(46,9,25,42,95)
y <- c(12,23,4,9,16)

plot(x, 
     y, 
     main="Grafico de Dispersão", 
     xlab="Valores de X", 
     ylab="Valores de Y",
     pch=19,
     col="#FF22FF",
    )

#Trabalhando Data Frame 
data()
Titanic
mtcars
View(Titanic)

vetorHp <- mtcars$hp
mean(mtcars$hp)
median(mtcars$hp)
sd(mtcars$hp) #desvio padrão


#Criando um Dataframe 
lista_empregados <-data.frame(
  id = c(1,2,3),
  nome = c("João", "Maria", "Jose"),
  salario = c(1000, 2347, 18777)
)

View(lista_empregados)
str(lista_empregados)
object.size(lista_empregados)
summary(lista_empregados)

#Importar Dados do Excel 
getwd() #diretorio 
install.packages("readxl")
library("readxl")

acidentes <- read_excel("acidentes_consolidado.xlsx")
View(acidentes)
summary(acidentes)
