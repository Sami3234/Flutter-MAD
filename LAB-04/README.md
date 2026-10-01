# CSC303 - Mobile Application Development (Lab 04)
## Student Digital ID Card & Campus Dashboard

A Flutter mobile and web application designed to display a Student's Digital Identity Card and interactive Campus Dashboard, built according to the CSC303 Mobile Application Development Lab specifications.

---

## 📸 Application Screenshots

<!-- You can drag and drop your 5 screenshot images directly into GitHub to replace these placeholders -->

| 1. Campus Dashboard | 2. Student ID Card |
| :---: | :---: |
| <!-- Drag & Drop Screenshot 1 Here --> <br/> *Dashboard Overview with AppBar & ID Card* | <!-- Drag & Drop Screenshot 2 Here --> <br/> *COMSATS Student ID Card & Active Dot* |

| 3. Navigation Drawer | 4. Enrolled Courses Page |
| :---: | :---: |
| <!-- Drag & Drop Screenshot 3 Here --> <br/> *Drawer with Student Profile Links* | <!-- Drag & Drop Screenshot 4 Here --> <br/> *Dynamic Enrolled Courses List* |

| 5. Quick Notes Section |
| :---: |
| <!-- Drag & Drop Screenshot 5 Here --> <br/> *Interactive Notes Input & Saved Notes List* |

---

## 📋 Features & Widget Implementations

### 1. Header & Navigation (Scaffold & AppBar & Drawer)
- **Scaffold**: Main layout structure wrapping the application.
- **AppBar**: Customized top bar with App Title (`Campus Dashboard`), Drawer Menu Icon, and Search Action Icon.
- **Drawer**: Slide-out navigation drawer displaying the student's identity profile and quick navigation links (`Student Profile`, `Digital ID Card`, `Enrolled Courses`).

### 2. Profile & Digital ID Card (Stack & Card & Container)
- **ID Card Layout**: Constructed using `Card` and `Container` with custom styling and rounded borders matching the official COMSATS University Islamabad Student Identity Card.
- **Profile Picture**: Framed student photograph with a light cyan border.
- **Green Active/Online Dot**: Implemented via a `Stack` widget with a positioned green circular badge indicator over the profile photo.
- **QR Code Verification**: Identity verification container with QR code for student credentials.

### 3. Student Details & Alignment (Column & Row)
- **Structured Info**: Student details (`Name`, `Roll No`, `Father Name`, `CNIC`, `Date of Birth`, `Validity`, `Program`, `Department`, `Semester`) aligned using `Column` and `Row` widgets.
- **Visual Spacing**: Proportional spacing using `SizedBox` and `Padding`.

### 4. Enrolled Courses Page (ListView.builder & ListTile)
- **Dedicated Courses Screen**: A dedicated `EnrolledCoursesPage` displaying the current semester's enrolled subjects.
- **Dynamic List**: Built using `ListView.builder` and styled `ListTile` widgets showing course codes, credit hours, and course instructors.

### 5. Quick Notes / Search Input (TextField & ElevatedButton)
- **Interactive Input**: A `TextField` allowing students to type quick notes or queries.
- **Submit Action**: An `ElevatedButton` that adds the note to a live, persistent list on the dashboard.
- **Saved Notes List**: Dynamic scrollable display of added notes with individual delete controls.

---

## 🚀 How to Run the Project

Ensure you are inside the `LAB-04` directory:

```bash
cd LAB-04
```

### Run on Edge (Web)
```bash
flutter run -d edge
```

### Run on Android
```bash
flutter run -d android
```
