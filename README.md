# Calculadora em Python

### Projeto de Calculadora - EBAC

## Como executar a calculadora:

### Windows: 

* Abra a pasta 'Windows'.
* Execute o arquivo 'calculadora.exe'.

### Linux:

* Utilize o cd (nome_diretorio) para se mover até o diretório clonado.
* No diretório clonado utilize o seguinte comando, chmod +x calculadora.sh (Esse comando tornara o arquivo executável.)
* Para finalizar basta utilizar ./calculadora.sh para executar.


## Explicação do código:

### Declaração de módulos e variáveis globais:

````python
import time
import sys
nome_user = [] # Armazena o nome do usuário.
armazenar_num2 = '' # Armazena o segundo número fornecido pelo usuário.
````

### Explicação inicial ao usuário:

Demonstra do que se trata o projeto.

````python
print('\nOlá, essa é uma calculadora construída em Python!')
`````

### Funções:

Cada função realiza uma operação matemática básica:

````python
def somar(a, b):
    return a + b
def sub(a, b):
    return a - b
def mult(a, b):
    return a * b
def div(a, b):
    return a / b
def div_int(a, b):
    return a // b
def div_rest(a, b):
    return a % b
def pot(a, b):
    return a ** b
````

### Coleta do nome do usuário:

Além de coletar o nome do usuário, trata a possibilidade do usuário não fornecer um nome.

````python
while len(nome_user) < 1:
    nome_usuario = input('\nPara começarmos digite seu nome: ')
    if nome_usuario == '':
        print('Por favor, digite seu nome.')
        continue
    else:
        nome_user.append(nome_usuario)

convert_nome_user = nome_user[0]
````

### Saudação e apresentação ao usuário: 

````python
print(f'\nPrazer em conhece-ló {convert_nome_user}, de agora em diante você poderá realizar operações matemáticas, siga as instruções seguintes.')
````

### Coleta do operador:

A coleta do operador demonstra ao usuário as possibilidades disponiveis e trata operadores inválidos fornecidos.

````python
while True:
    input1_user = input('\nQual operação gostaria de realizar? (s = Soma, sub = Subtração, '
                   'mult = Multiplicação, div = Divisão, div_int = Divisão inteira, '
                   'div_rest = Resto da divisão, pot = potência)\n').lower()
    time.sleep(2)

    trocar_operador = '' # Armazena se o usuário vai querer trocar de operador.
    escolha_operador_user = '' # Armazena a escolha atual do operador escolhido pelo usuário.
    operadores_validos = ('s', 'sub', 'mult', 'div', 'div_int', 'div_rest', 'pot') # Armazena os operadores 'validos'.

    if input1_user in operadores_validos:
        if input1_user == 's':
            print('\nVocê escolheu a soma, vamos seguir...\n')
            time.sleep(1)
            escolha_operador_user = '+'
        elif input1_user == 'sub':
            print('\nVocê escolheu a subtração, vamos seguir...\n')
            time.sleep(1)
            escolha_operador_user = '-'
        elif input1_user == 'mult':
            print('\nVocê escolheu a multiplicação, vamos seguir...\n')
            time.sleep(1)
            escolha_operador_user = '*'
        elif input1_user == 'div':
            print('\nVocê escolheu a divisão, vamos seguir...\n')
            time.sleep(1)
            escolha_operador_user = '/'
        elif input1_user == 'div_int':
            print('\nVocê escolheu a divisão inteira, vamos seguir...\n')
            time.sleep(1)
            escolha_operador_user = '//'
        elif input1_user == 'div_rest':
            print('\nVocê escolheu o resto da divisão, vamos seguir...\n')
            time.sleep(1)
            escolha_operador_user = '%'
        elif input1_user == 'pot':
            print('\nVocê escolheu a potência, vamos seguir...\n')
            time.sleep(1)
            escolha_operador_user = '**'
    else:
        print('\nOperador inválido! Tente novamente...')
        continue
````

### Coleta de númeradores:

Além de coletar os númeradores trata a possibilidade do usuário fornecer um número vago.

````python
    while True:
        num1_str = input('Digite o número 1 para realizar sua operação: ')
        if num1_str == '':
            print('Digite o número 1, por favor.')
            continue
        while True:
            num2_str = input('Digite o número 2 para realizar sua operação: ')
            if num2_str == '':
                print('Digite o número 2, por favor.')
                continue
            else:
                armazenar_num2 = num2_str
                break

        num1_convert = int(num1_str)
        num2_convert = int(armazenar_num2)
````

### Condicionais é tratamento de possíveis problemas:

As condicionais validam o que o usuário escolheu, utilizam a função correspondente e tratam possibilidades de 'ZeroDivisionError' para operadores como, 'Divisão', 'Divisão inteira' ou 'Resto da divisão'.

````python
        if escolha_operador_user == '+':
            resultado = somar(num1_convert, num2_convert)
        elif escolha_operador_user  == '-':
            resultado = sub(num1_convert, num2_convert)
        elif escolha_operador_user  == '*':
            resultado = mult(num1_convert, num2_convert)
        elif escolha_operador_user  == '/':
            try:
                resultado = div(num1_convert, num2_convert)
            except ZeroDivisionError:
                print('\nNão é possível dividir por zero! Informe os números novamente.\n')
                continue
        elif escolha_operador_user  == '//':
            try:
                resultado = div_int(num1_convert, num2_convert)
            except ZeroDivisionError:
                print('\nNão é possível realizar uma divisão inteira por zero! Informe os números novamente.\n')
                continue
        elif escolha_operador_user  == '%':
            try:
                resultado = div_rest(num1_convert, num2_convert)
            except ZeroDivisionError:
                print('\nNão é possível realizar um resto da divisão por zero! Informe os números novamente.\n')
                continue
        elif escolha_operador_user == '**':
            resultado = pot(num1_convert, num2_convert)
        else:
            sys.exit('\nErro inesperado, encerrando sistema.\n')
````

### Resultado Final, repetição de operador é troca de operador.

Demonstra o resulta final ao usuário, possibilita a reutilização do mesmo operador ou a troca de operador. 

````python
print(f'\nO resultado da operação {num1_convert} {escolha_operador_user} {num2_convert} é: {resultado}')
        continuar = input('\nGostaria de utilizar o mesmo operador em uma nova operação: (S/N)\n').lower()
        if continuar == 's':
            continue
        else:
            print('Operação finalizada!')
            break
    trocar_operador = input('\nGostaria de realizar outra operação: (S/N)\n').lower()
    if trocar_operador == 's':
        continue
    else:
        print('Calculadora finalizada! Tchau :)')
        break
````