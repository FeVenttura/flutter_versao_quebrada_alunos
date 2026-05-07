# 🚀 Desafio Aula 11: Otimização de Performance (Flutter)

Este repositório contém a refatoração de um aplicativo Flutter que foi construído com "erros intencionais" de performance. O objetivo deste projeto é demonstrar a aplicação de boas práticas em renderização de listas, gerenciamento de imagens e redução de rebuilds desnecessários.

## ⚠️ O Problema (Versão Quebrada)
A versão inicial do aplicativo sofria de graves problemas de performance e consumo de memória devido às seguintes implementações:
* **Renderização Simultânea:** Uso de `Column` dentro de `SingleChildScrollView` e `GridView.count` renderizando todos os 200 itens simultaneamente na árvore de widgets.
* **Consumo Excessivo de Memória e Jank:** A falta de *lazy loading* causava alto consumo de memória e quedas severas de FPS (jank) ao fazer scroll.
* **Gargalo de Rede:** Uso de `Image.network` baixando imagens de alta resolução repetidamente sem nenhum mecanismo de cache.
* **Rebuilds Desnecessários:** Gerenciamento de estado ineficiente na `main.dart` e navegação incorreta destruindo a árvore de widgets (uso de `runApp` no lugar de rotas).

---

## 🛠️ As Soluções Aplicadas (Versão Otimizada)

Para transformar o app em uma aplicação fluida e escalável, as seguintes melhorias foram implementadas:

### 1. Implementação de Lazy Loading (Listas e Grids)
* **ListView.builder:** Substituímos a `Column` engessada pelo `ListView.builder`. Isso garante que apenas os itens visíveis na tela sejam renderizados (lazy loading automático), mantendo o uso de memória constante O(1).
* **GridView.builder:** O mesmo princípio foi aplicado ao Grid. Trocamos a passagem direta de uma lista estática `.map().toList()` por um construtor otimizado para lidar com grandes volumes de dados de forma sob demanda.

### 2. Cache Inteligente de Imagens
* Adicionamos o pacote `cached_network_image`.
* Agora as imagens são cacheadas automaticamente no disco do dispositivo, evitando redownloads desnecessários.
* Implementamos `placeholder` (indicadores de carregamento) e `errorWidget` para melhorar a experiência do usuário (UX) enquanto as imagens são processadas.
* Reduzimos a resolução das imagens requisitadas nas URLs para tamanhos adequados ao layout (ex: `400x300` e `200x200`).

### 3. Correção de Rebuilds e Navegação
* Removemos o `StatefulWidget` inútil da `main.dart`, convertendo-a para `StatelessWidget`.
* Corrigimos a navegação do aplicativo, substituindo o uso destrutivo do `runApp()` pelo método nativo e correto: `Navigator.push()`.
* Removemos o tema visual exagerado e escondemos a faixa de debug (`debugShowCheckedModeBanner: false`).

---

## 📊 Conclusões (Análise via DevTools)
As mudanças acima podem ser comprovadas utilizando o **Flutter DevTools (Performance Profiler)**. 
Na versão quebrada, o *widget rebuild tracker* evidenciava a recriação massiva de componentes. Após as otimizações, a taxa de FPS se estabilizou (FPS médio excelente) e os picos de uso de memória desapareceram, comprovando que componentes construtores `.builder` são mandatórios para listas de tamanho dinâmico ou superior a 50 itens.