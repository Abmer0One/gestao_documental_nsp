# Liturgia Gestão Web 🙏

Aplicação web desenvolvida em Flutter para gestão de documentos litúrgicos e administração de recursos para celebrações religiosas.

## 📋 Sobre o Projeto

O **Liturgia Gestão Web** é uma plataforma completa para gerenciamento de documentos litúrgicos, permitindo organização eficiente de leituras, cantos, eucaristia e outros elementos essenciais para as celebrações religiosas.

## 🚀 Funcionalidades

### 📚 Gestão de Documentos
- **Upload e organização** de documentos litúrgicos
- **Categorização** por tipo (leituras, cantos, orações, etc.)
- **Pesquisa avançada** por período, categoria e palavras-chave
- **Visualização em grid** com miniaturas e detalhes rápidos
- **Filtros dinâmicos** por período litúrgico

### 👥 Administração
- **Sistema de autenticação** seguro
- **Gestão de utilizadores** com diferentes níveis de permissão
- **Dashboard administrativo** com estatísticas
- **Controle de acesso** baseado em roles

### 📱 Interface Responsiva
- **Design adaptativo** para desktop, tablet e mobile
- **Sidebar menu** intuitivo
- **Tema claro/escuro** (em desenvolvimento)
- **Notificações em tempo real**

## 🛠️ Tecnologias Utilizadas

### Frontend
- **Flutter** 3.x - Framework principal
- **Dart** - Linguagem de programação
- **Material Design 3** - Design system
- **Responsive Layout** - Adaptação para diferentes tamanhos de tela

### Backend & Serviços
- **ImageKit** - CDN para imagens e assets
- **Firebase** (em planejamento) - Autenticação e hosting
- **RESTful API** - Comunicação com backend

### Ferramentas de Desenvolvimento
- **VS Code** - IDE principal
- **Flutter DevTools** - Debugging e performance
- **Git** - Controle de versão

## 📁 Estrutura do Projeto

```
lib/
├── app.dart                 # Configuração principal do app
├── main.dart               # Ponto de entrada
├── controllers/            # Lógica de negócio
│   ├── auth_controller.dart
│   ├── book_controller.dart
│   └── documentos_controller.dart
├── models/                 # Modelos de dados
│   ├── book_model.dart
│   ├── categoria_documento.dart
│   ├── documento_model.dart
│   └── documento.dart
├── views/                  # Telas e widgets
│   ├── documentos/        # Módulo de documentos
│   ├── home_page.dart
│   ├── login_page.dart
│   └── register_page.dart
├── services/              # Serviços e APIs
│   └── document_service.dart
├── widgets/               # Componentes reutilizáveis
│   ├── sidebar_menu.dart
│   └── custom_text_field.dart
└── routes/               # Configuração de rotas
    └── app_routes.dart
```

## 🚦 Como Começar

### Pré-requisitos
- Flutter SDK 3.x ou superior
- Dart SDK 2.x ou superior
- Git

### Instalação

1. **Clone o repositório**
```bash
git clone https://github.com/seu-usuario/liturgia-gestao-web.git
cd liturgia-gestao-web
```

2. **Instale as dependências**
```bash
flutter pub get
```

3. **Configure as variáveis de ambiente**
Crie um arquivo `.env` na raiz do projeto:
```env
IMAGEKIT_PUBLIC_KEY=public_ft4/T3DJ4ITT0hhnf0U913Li1SU=
IMAGEKIT_URL_ENDPOINT=https://ik.imagekit.io/zjvcsnfu6
```

4. **Execute o projeto**
```bash
# Desenvolvimento
flutter run -d chrome

# Produção
flutter build web
```

## 🔧 Configuração de Desenvolvimento

### VS Code Extensions Recomendadas
- Flutter
- Dart
- Bracket Pair Colorizer
- Material Icon Theme

### Comandos Úteis
```bash
# Limpar cache
flutter clean

# Atualizar dependências
flutter pub upgrade

# Análise de código
flutter analyze

# Testes
flutter test
```

## 🌐 Deploy

### Firebase Hosting
```bash
# Instale o Firebase CLI
npm install -g firebase-tools

# Faça login
firebase login

# Inicialize o projeto
firebase init hosting

# Deploy
firebase deploy
```

### Outras opções
- **GitHub Pages**
- **Netlify**
- **Vercel**

## 🤝 Contribuindo

1. Faça um Fork do projeto
2. Crie uma branch para sua feature (`git checkout -b feature/AmazingFeature`)
3. Commit suas mudanças (`git commit -m 'Add some AmazingFeature'`)
4. Push para a branch (`git push origin feature/AmazingFeature`)
5. Abra um Pull Request

## 📄 Licença

Este projeto está sob a licença MIT. Veja o arquivo [LICENSE](LICENSE) para mais detalhes.

## 👥 Autores

- **Seu Nome** - *Trabalho inicial* - [SeuGitHub](https://github.com/seu-usuario)

## 🙏 Agradecimentos

- Comunidade Flutter Brasil
- Material Design Team
- Todos os contribuidores open source

## 📞 Suporte

Para suporte, envie um email para: suporte@liturgia-gestao.com ou entre em nosso canal do Discord.

---

**Nota:** Este projeto está em desenvolvimento contínuo. Novas funcionalidades estão sendo adicionadas regularmente.
