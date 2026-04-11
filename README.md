# README: CorteX Seamless Cybersecurity

[cite_start]**CorteX** is a native Android utility developed using the **Flutter** framework that integrates security checks directly into the user's natural mobile workflow[cite: 63, 67, 121]. [cite_start]It eliminates the need for manual copy-pasting by embedding security verification into the system-level text selection menu[cite: 63, 121].

---

## Technical Architecture

[cite_start]The application is built as a high-fidelity functional prototype designed to bridge the gap between modern cross-platform UI and legacy Android native integrations[cite: 67, 116].

### Core Stack
* [cite_start]**Framework:** Flutter (Dart) for high-performance, cross-platform UI development[cite: 69].
* [cite_start]**Native Integration:** Utilizes Android **Intents (PROCESS_TEXT)** to inject the "CorteX" option directly into the system's text-selection menu (alongside Copy/Paste)[cite: 123, 164].
* [cite_start]**Compatibility Layer:** The build system was specifically downgraded to **Java 8** to maintain compatibility with the legacy native plugins required for the text-selection menu, resolving conflicts with modern Java 17 builds[cite: 116, 117].

### Integrated APIs
The tool leverages several industry-standard APIs to provide real-time security insights:
* [cite_start]**Gemini API:** Used for on-the-spot summarization of complex digital agreements and long-form text[cite: 70].
* [cite_start]**Google Safe Browsing API:** Powers the URL Security Checker to identify malicious or phishing links[cite: 70, 86].
* [cite_start]**Have I Been Pwned API:** Enables the Data Breach Scanner to check if a user's email has been compromised[cite: 70, 92].

---

##  Key Technical Features

### 1. Seamless Native Integration
[cite_start]Instead of forcing users to open a separate app, CorteX appears as a native button when text is selected[cite: 63, 133]. [cite_start]This allows for **instantaneous verification** without losing momentum in the current task[cite: 60, 61].

### 2. Interactive Summary Menu
[cite_start]To reduce cognitive load, the app features an **Interactive Summary Menu**[cite: 31, 118]. This allows users to toggle between:
* [cite_start]**Short/Long Summaries**[cite: 119].
* [cite_start]**Legality Checks:** Specifically highlighting dense legal terms[cite: 119].

### 3. Real-Time Alert System
The mobile client handles immediate security feedback, including:
* [cite_start]**Full-screen "Danger" alerts** when a malicious URL is detected[cite: 180, 190].
* [cite_start]**Data Breach Notifications** which include rapid action plans for compromised accounts[cite: 63, 189].

---

## Testing & Deployment

* [cite_start]**Target Environment:** Tested on **Pixel 7** physical hardware and emulators with Google Play Services to ensure stable native menu integration[cite: 106, 130].
* [cite_start]**Scalability:** The architecture is designed to be highly scalable, using standard Android Intent protocols and cloud-based API calls[cite: 123].
* [cite_start]**IDE/Tools:** Developed using **Cursor** and **Windsurf** for AI-assisted coding and **Figma** for UI/UX design[cite: 71, 130].

---

## Known Issues & Solutions
* [cite_start]**The "Gradle File Hell":** During development, a massive conflict occurred between Flutter’s Java 17 requirement and the text menu plugin's Java 8 requirement[cite: 128]. [cite_start]This was resolved through deep technical debugging and a strategic build system downgrade[cite: 117, 129].

How do you plan to handle the authentication for the different security APIs in your production build?
