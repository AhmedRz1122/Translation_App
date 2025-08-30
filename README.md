
---

# Translation App 🌐

A sleek, modern translation application built with **Flutter** frontend and **Node.js/Express** backend, powered by **OpenAI's language models** for accurate translations.

---

## ✨ Features

* **Multi-language Support** – Translate between 9 languages: English, Spanish, French, German, Italian, Chinese, Japanese, Korean, and Russian
* **Modern UI** – Dark theme with cyan accents and responsive design
* **Language Swap** – Instantly switch between source and target languages
* **Real-time Translation** – Fast, accurate translations using OpenAI API
* **Cross-platform** – Works seamlessly on mobile, desktop, and web
* **Connection Testing** – Built-in frontend-backend connectivity verification

---

## 🛠️ Technology Stack

### Frontend

* **Flutter** – Cross-platform UI framework
* **HTTP Client** – API communication
* **Material Design** – Modern UI components

### Backend

* **Node.js** – Runtime environment
* **Express.js** – Web framework
* **CORS** – Cross-origin resource sharing
* **LangChain/OpenAI** – Translation engine
* **dotenv** – Environment variable management

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK
* Node.js
* OpenAI API key

### Installation

#### 1. Clone the repository

```bash
git clone https://github.com/your-username/alpha-translation.git
cd alpha-translation
```

#### 2. Backend Setup

```bash
cd backend
npm install
echo "OPENAI_API_KEY=your_openai_api_key_here" > .env
npm start
```

#### 3. Frontend Setup

```bash
cd translate
flutter pub get
flutter run
```

---

## 📁 Project Structure

```
alpha-translation/
├── translation_backend/
│   ├── server.js                 # Express server setup
│   ├── openaiService.js          # OpenAI integration
│   ├── translationRoutes.js      # API routes
│   ├── translationController.js  # Business logic
│   └── package.json
├── translation_frontend/translate/
│   ├── lib/
│   │   └── main.dart             # Flutter application
│   ├── assets/
│   │   └── images/               # App icons and logos
│   └── pubspec.yaml
└── README.md
```

---

## 🌟 Key Features Implementation

* **Splash Screen** – Beautiful animated welcome screen
* **Responsive Design** – Adapts to mobile and desktop layouts
* **Language Selection** – Intuitive chip-based selector
* **Error Handling** – Comprehensive connection and API error management
* **Loading States** – Visual feedback during translation process

---

## 🔧 API Endpoints

* `POST /api/translate` – Translate text between languages
* `GET /` – Health check endpoint
* `GET /test` – Connection test endpoint

---

## 📸 Screenshots

The app features:

* Dark theme with cyan accents
* Clean, modern interface
* Animated splash screen
* Responsive layout for all screen sizes

---

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

---

## ⚠️ Troubleshooting

If you encounter connection issues:

1. Ensure backend is running on port **3000**
2. Verify your **OpenAI API key** is correctly set
3. Check that **CORS** is properly configured for your environment

---

**Note**: Add your OpenAI API key to the backend `.env` file for the application to function properly.

---


