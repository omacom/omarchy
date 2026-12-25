# Branding

A proteção de ecrã e o ecrã Sobre mostram ambos o logótipo do Omarchy, desenhado em carateres de texto. Podes substituí-lo pelo logótipo da tua empresa, pela tua própria arte ou por algumas palavras. Ambos se alteram em _Aparência > Branding_ no menu do Omarchy (`Super + Space`).

### Proteção de ecrã

Altera o logótipo da proteção de ecrã em _Aparência > Branding > Proteção de ecrã_. É um logótipo ASCII, por isso podes editar o texto diretamente, mas também podes dar-lhe uma imagem png ou svg, e o Omarchy converte isso para ASCII. Fica mesmo fixe.

![A proteção de ecrã a animar o logótipo do Omarchy em carateres de texto](images/branding-screensaver.webp)

Há três entradas nesse menu:

- **Editar Texto** abre `~/.config/omarchy/branding/screensaver.txt` no teu editor. Escreve ou cola o que quiseres: arte ASCII, o teu nome, um palavrão. Guarda e sai, e a proteção de ecrã arranca imediatamente para a poderes ver.
- **Definir a Partir de uma Imagem** abre um seletor de ficheiros para um png ou svg, converte-o para ASCII e mostra-te o resultado. Logótipos com uma silhueta nítida funcionam muito melhor do que fotografias.
- **Repor Predefinição** volta a pôr o logótipo do Omarchy.

### Ecrã Sobre

As mesmas três opções estão em _Aparência > Branding > Sobre_ para o ecrã _Sobre_ que obténs a partir do menu do Omarchy, e funcionam exatamente da mesma forma. O ficheiro é `~/.config/omarchy/branding/about.txt`, e a janela Sobre surge após cada alteração. A arte do Sobre é convertida para um tamanho mais pequeno do que a da proteção de ecrã, já que tem de caber numa janela em vez de encher o teu ecrã.

Enquanto a janela estiver aberta, uma faixa de luz branca brilhante atravessa a arte de poucos em poucos segundos. A tua própria arte também a recebe, desde que cada carácter nela ocupe apenas uma coluna, que é o caso de tudo o que o _Definir a Partir de uma Imagem_ produz. A arte feita com emoji ou carateres de largura dupla fica parada, e o ecrã também fica se mantiveres uma configuração do fastfetch que seja tua. É de propósito, não é um erro.

![O ecrã Sobre com o logótipo do Omarchy ao lado de detalhes de hardware e software](images/branding-about.webp)

### Converter as imagens por ti próprio

Ambas as opções _Definir a Partir de uma Imagem_ estão simplesmente a chamar `omarchy transcode ascii`, que podes executar diretamente se quiseres controlar a conversão:

```
omarchy transcode ascii ~/logo.svg ~/.config/omarchy/branding/screensaver.txt --width 100
```

Aceita `--width` e `--height` em colunas e linhas do terminal, um `--mode` que pode ser `braille` (a predefinição, e muito mais fino) ou `block`, uma percentagem `--threshold` para decidir que píxeis contam como parte do logótipo, e `--invert` para quando o teu logótipo for claro sobre um fundo escuro. Se uma conversão sair como uma mancha, normalmente é no limiar que tens de mexer.

### Palavras em vez de um logótipo

`omarchy ascii` desenha texto em Delta Corps Priest 1, a fonte FIGlet em que a própria marca tipográfica do Omarchy é desenhada, para que uma proteção de ecrã possa dizer alguma coisa em vez de mostrar uma imagem:

```
omarchy ascii "Back in five" > ~/.config/omarchy/branding/screensaver.txt
```

Recebe o texto como argumentos, ou lê-o de um pipe quando não recebe nenhum. A fonte só tem letras e espaços, sem dígitos nem pontuação, por isso tudo o resto fica de fora, e o comando diz-te que carateres deixou cair.
