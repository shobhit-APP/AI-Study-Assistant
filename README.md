# AI Study Assistant 🤖📚

An intelligent Flutter-powered study companion that transforms your notes and content into comprehensive study materials using Google's Gemini AI. Create summaries, generate multiple-choice questions, and get detailed Q&A pairs to enhance your learning experience.

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=for-the-badge&logo=flutter&logoColor=white)
![Dart](https://img.shields.io/badge/Dart-0175C2?style=for-the-badge&logo=dart&logoColor=white)
![Google Gemini](https://img.shields.io/badge/Google%20Gemini-4285F4?style=for-the-badge&logo=google&logoColor=white)
![License](https://img.shields.io/badge/License-MIT-green?style=for-the-badge)

## ✨ Features

### 🧠 AI-Powered Study Tools

- **Smart Summaries**: Convert lengthy notes into concise, bullet-point summaries
- **MCQ Generation**: Create multiple-choice questions with explanations for self-testing
- **Q&A Pairs**: Generate comprehensive question-answer sets for deeper understanding
- **Instant Processing**: Real-time AI analysis powered by Gemini 1.5 Flash

### 🎨 Modern User Experience

- **Intuitive Interface**: Clean, responsive design optimized for all screen sizes
- **Cross-Platform**: Seamless experience on Android, iOS, and Web
- **Dark/Light Themes**: Adaptive theming for comfortable studying
- **Smooth Animations**: Polished interactions and loading states

### 🚀 Technical Excellence

- **Flutter 3.6+**: Built with the latest Flutter framework
- **Responsive Design**: Powered by Sizer for perfect scaling across devices
- **Offline-Ready**: Cached network images and local storage support
- **Error Handling**: Robust error management with user-friendly feedback

## 📱 Screenshots

<details>
<summary>View App Screenshots</summary>

|                Landing Screen                 |                 Note Input                  |                 AI Results                  |
| :-------------------------------------------: | :-----------------------------------------: | :-----------------------------------------: |
| Modern welcome screen with feature highlights | Intuitive text input with character counter | AI-generated summaries, MCQs, and Q&A pairs |

</details>

## 🛠️ Installation & Setup

### Prerequisites

- **Flutter SDK**: ^3.6.0
- **Dart SDK**: ^3.6.0
- **Google Gemini API Key**: [Get your API key](https://aistudio.google.com/app/apikey)
- **Development Environment**: Android Studio, VS Code, or IntelliJ IDEA

### Quick Start

1. **Clone the repository**

   ```bash
   git clone https://github.com/your-username/ai-study-assistant.git
   cd ai-study-assistant
   ```

2. **Install dependencies**

   ```bash
   flutter pub get
   ```

3. **Configure Environment Variables**

   Create an `env.json` file in the root directory:

   ```json
   {
     "GEMINI_API_KEY": "your_gemini_api_key_here"
   }
   ```

   > ⚠️ **Security Note**: Never commit your API keys to version control. Add `env.json` to your `.gitignore` file.

4. **Run the application**

   **Using Command Line:**

   ```bash
   flutter run --dart-define-from-file=env.json
   ```

   **Using VS Code:**
   Create `.vscode/launch.json`:

   ```json
   {
     "version": "0.2.0",
     "configurations": [
       {
         "name": "AI Study Assistant",
         "request": "launch",
         "type": "dart",
         "program": "lib/main.dart",
         "args": ["--dart-define-from-file", "env.json"]
       }
     ]
   }
   ```

   **Using Android Studio:**

   - Run → Edit Configurations
   - Add to "Additional arguments": `--dart-define-from-file=env.json`

## 🏗️ Project Architecture

```
lib/
├── core/                   # Core utilities and exports
├── presentation/           # UI screens and widgets
│   ├── landing_screen/    # Welcome screen with app intro
│   ├── note_input_screen/ # Text input with validation
│   ├── loading_screen/    # AI processing with progress
│   ├── results_display_screen/ # Generated study materials
│   └── splash_screen/     # App initialization
├── services/              # AI integration and API clients
│   ├── ai_study_service.dart    # Main study AI service
│   ├── gemini_service.dart      # Gemini API configuration
│   └── gemini_client.dart       # HTTP client for Gemini
├── theme/                 # App theming and styling
├── widgets/               # Reusable UI components
├── routes/                # Navigation management
└── main.dart             # Application entry point
```

## 🎯 How It Works

### 1. **Content Input**

Users paste or type their study notes, lecture content, or any text material they want to study.

### 2. **AI Processing**

The app sends the content to Google's Gemini 1.5 Flash model with carefully crafted prompts for different study formats.

### 3. **Study Material Generation**

- **Summaries**: Key points extracted and formatted as bullet points
- **MCQs**: Multiple-choice questions with 4 options, correct answers, and explanations
- **Q&A**: Comprehensive question-answer pairs for deeper understanding

### 4. **Interactive Results**

Users can review all generated materials in an organized, easy-to-read format optimized for studying.

## 🔧 Configuration

### API Rate Limits

The app uses Gemini 1.5 Flash with these configurations:

- **Model**: `gemini-1.5-flash-002`
- **Max Tokens**: 2048
- **Temperature**: 0.7 (balanced creativity/consistency)

### Customization Options

You can modify AI behavior in `lib/services/ai_study_service.dart`:

- Adjust prompt templates for different output formats
- Change temperature settings for more/less creative responses
- Modify token limits based on your content length needs

## 📦 Dependencies

### Core Framework

- **flutter**: ^3.16.0 - Cross-platform UI toolkit
- **sizer**: ^2.0.15 - Responsive design utilities

### AI & Networking

- **dio**: ^5.8.0 - HTTP client for API requests
- **connectivity_plus**: ^6.1.4 - Network connectivity monitoring

### UI & Visualization

- **google_fonts**: ^6.1.0 - Typography system
- **flutter_svg**: ^2.0.9 - SVG image support
- **cached_network_image**: ^3.3.1 - Optimized image loading
- **fl_chart**: ^0.65.0 - Data visualization
- **fluttertoast**: ^8.2.4 - User notifications

### Storage & Utilities

- **shared_preferences**: ^2.2.2 - Local data persistence
- **universal_html**: ^2.2.4 - Cross-platform HTML support

## 🚀 Deployment

### Android Release

```bash
flutter build apk --release --dart-define-from-file=env.json
```

### iOS Release

```bash
flutter build ios --release --dart-define-from-file=env.json
```

### Web Release

```bash
flutter build web --release --dart-define-from-file=env.json
```

## 🤝 Contributing

We welcome contributions! Please follow these guidelines:

1. **Fork** the repository
2. **Create** a feature branch (`git checkout -b feature/AmazingFeature`)
3. **Commit** your changes (`git commit -m 'Add some AmazingFeature'`)
4. **Push** to the branch (`git push origin feature/AmazingFeature`)
5. **Open** a Pull Request

### Code Style

- Follow [Flutter's style guide](https://flutter.dev/docs/development/tools/formatting)
- Use `flutter format` before committing
- Ensure all tests pass with `flutter test`

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🔒 Privacy & Security

- **API Keys**: Securely managed through environment variables
- **Data Processing**: Content is processed by Google's Gemini API - review [Google's Privacy Policy](https://policies.google.com/privacy)
- **Local Storage**: Only user preferences stored locally, no sensitive data cached

## ❓ Troubleshooting

### Common Issues

**Q: "GEMINI_API_KEY is not configured" error**
A: Ensure your `env.json` file is created with a valid API key and you're running with `--dart-define-from-file=env.json`

**Q: API requests failing**
A: Check your internet connection and verify your Gemini API key is active and has sufficient quota

**Q: App crashes on startup**
A: Ensure all dependencies are installed (`flutter pub get`) and you're using Flutter 3.6+

### Getting Help

- 📖 Check our [Wiki](../../wiki) for detailed guides
- 🐛 Report bugs via [Issues](../../issues)
- 💬 Join discussions in [Discussions](../../discussions)

## 🙏 Acknowledgments

- **Google Gemini AI** - Powering intelligent study material generation
- **Flutter Team** - Exceptional cross-platform framework
- **Open Source Community** - Amazing packages and inspiration
- **Rocket.new** - Development platform and tooling

## 🌟 Support the Project

If this app helps your studies, please:

- ⭐ Star this repository
- 🐛 Report bugs and suggest features
- 🤝 Contribute to development
- 📢 Share with fellow students

---

**Built with ❤️ using [Flutter](https://flutter.dev) and [Google Gemini AI](https://ai.google.dev/)**

_Transform your notes into powerful study materials with the magic of AI!_ ✨📚🤖
