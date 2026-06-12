# Godot 4.6.3 - Composição vs Herança

Este projeto demonstra a aplicação prática do padrão de design de **Composição** em vez de **Herança** no Godot Engine 4.6.3. O objetivo é evitar árvores de herança rígidas e profundas, promovendo um código mais modular, reutilizável e fácil de manter.

## Introdução

Em vez de criar uma hierarquia complexa (ex: `BaseEntity` -> `MovingEntity` -> `CollectableEntity`), este projeto utiliza a composição. Cada funcionalidade é encapsulada em um nó componente independente que pode ser anexado a qualquer objeto. Isso permite que você adicione comportamentos como rotação, elasticidade ou coleta a qualquer nó apenas adicionando o componente correspondente como filho.

## Requisitos

- **Godot Engine**: Versão 4.6.3 ou superior.

## Como Rodar

1. Clone este repositório para sua máquina local.
2. Abra o Godot Engine e clique em **Import**.
3. Selecione o arquivo `project.godot` na pasta do projeto.
4. Após carregar, abra a cena `res://scenes/main.tscn` ou `res://scenes/composition.tscn`.
5. Pressione **F5** para executar o projeto.

## Guia de Uso dos Componentes

Para utilizar os componentes, basta arrastá-los para dentro da cena do seu objeto (ex: `Composition`):

- **RotatorComponent**: Adicione como filho do nó que deseja rotacionar. No Inspector, ajuste a variável `rotation_speed` para definir a velocidade.
- **ElasticComponent**: Adicione ao nó para aplicar um efeito de escala (tween) cíclico. Configure `scale_factor` e `duration` no Inspector.
- **CollectableComponent**: Adicione a objetos que podem ser coletados. Configure o `area_mask` e conecte o sinal `collected` para disparar lógica personalizada (como pontuação ou destruição).

## Licença

Este projeto está licenciado sob a licença **MIT**. Sinta-se à vontade para usar, modificar e distribuir conforme necessário.

## Mais Informações

Para uma explicação detalhada sobre a implementação e os conceitos abordados, confira o post completo no meu [Ko-fi](https://ko-fi.com/post/Heranca-vs-Composicao-na-Godot-O-Guia-Pratico-V4U8219QVF).