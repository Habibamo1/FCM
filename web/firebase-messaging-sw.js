importScripts("https://www.gstatic.com/firebasejs/9.6.11/firebase-app-compat.js");
importScripts("https://www.gstatic.com/firebasejs/9.6.11/firebase-messaging-compat.js");

firebase.initializeApp({
    apiKey: "AIzaSyCLOcYit1Qzq5G7GU-m2DlXcLvTYI42soQ",
    authDomain: "todo-52adc.firebaseapp.com",
    projectId: "todo-52adc",
    storageBucket: "todo-52adc.firebasestorage.app",
    messagingSenderId: "386356120213",
    appId: "1:386356120213:web:28277d92b5d78ca1cf299c",
    measurementId: "G-Z13TCETZW9"
});

const messaging = firebase.messaging();

messaging.onBackgroundMessage(function (payload) {
    console.log("Received background message ", payload);
    const notificationTitle = payload.notification.title;
    const notificationOptions = {
        body: payload.notification.body,
    };

    self.registration.showNotification(notificationTitle, notificationOptions);
});

// Import the functions you need from the SDKs you need
// import { initializeApp } from "firebase/app";
// import { getAnalytics } from "firebase/analytics";
// // TODO: Add SDKs for Firebase products that you want to use
// // https://firebase.google.com/docs/web/setup#available-libraries

// // Your web app's Firebase configuration
// // For Firebase JS SDK v7.20.0 and later, measurementId is optional
// const firebaseConfig = {
//   apiKey: "AIzaSyCLOcYit1Qzq5G7GU-m2DlXcLvTYI42soQ",
//   authDomain: "todo-52adc.firebaseapp.com",
//   projectId: "todo-52adc",
//   storageBucket: "todo-52adc.firebasestorage.app",
//   messagingSenderId: "386356120213",
//   appId: "1:386356120213:web:28277d92b5d78ca1cf299c",
//   measurementId: "G-Z13TCETZW9"
// };

// // Initialize Firebase
// const app = initializeApp(firebaseConfig);
// const analytics = getAnalytics(app);