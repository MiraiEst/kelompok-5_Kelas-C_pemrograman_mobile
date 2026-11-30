importScripts('https://www.gstatic.com/firebasejs/13.3.0/firebase-app-compat.js');
importScripts('https://www.gstatic.com/firebasejs/13.3.0/firebase-messaging-compat.js');

firebase.initializeApp({
  "apiKey": "AIzaSyC6_LTavFxkFrcVDvB86sLAlDWhqMqe8Yc",
  "appId": "1:526772532249:web:58966146f361144e476688",
  "messagingSenderId": "526772532249",
  "projectId": "imagi-auction-k5c",
  "authDomain": "imagi-auction-k5c.firebaseapp.com",
  "storageBucket": "imagi-auction-k5c.firebasestorage.app"
});

const messaging = firebase.messaging();

