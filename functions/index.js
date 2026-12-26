/**
 * Import function triggers from their respective submodules:
 *
 * const {onCall} = require("firebase-functions/v2/https");
 * const {onDocumentWritten} = require("firebase-functions/v2/firestore");
 *
 * See a full list of supported triggers at https://firebase.google.com/docs/functions
 */


const { onDocumentCreated } = require("firebase-functions/v2/firestore");
const { initializeApp } = require("firebase-admin/app");
const { getFirestore } = require("firebase-admin/firestore");
const { getMessaging } = require("firebase-admin/messaging");

initializeApp();

async function notifyUser(userId, title, body) {
  const user = await getFirestore().doc(`users/${userId}`).get();

  const fid = user.data()?.fid;
  if (!fid) {
    console.log("No fid for", userId);
    return;
  }

  await getMessaging().send({
    fid,
    notification: { title, body },
    android: {
      priority: "high",
      notification: { channelId: "requests" }, 
    },
  });
}

exports.notifyProvider = onDocumentCreated(
  "Notification/{providerId}/Request/{requestId}",
  (event) =>
    notifyUser(
      event.params.providerId,
      "New reservation request",
      "You have a new request."
    )
);

exports.notifyAccepted = onDocumentCreated(
  "Notification/{userId}/AcceptedRequest/{requestId}",
  (event) =>
    notifyUser(
      event.params.userId,
      "Request accepted",
      "Your reservation request was accepted."
    )
);
// For cost control, you can set the maximum number of containers that can be
// running at the same time. This helps mitigate the impact of unexpected
// traffic spikes by instead downgrading performance. This limit is a
// per-function limit. You can override the limit for each function using the
// `maxInstances` option in the function's options, e.g.
// `onRequest({ maxInstances: 5 }, (req, res) => { ... })`.
// NOTE: setGlobalOptions does not apply to functions using the v1 API. V1
// functions should each use functions.runWith({ maxInstances: 10 }) instead.
// In the v1 API, each function can only serve one request per container, so
// this will be the maximum concurrent request count.

// Create and deploy your first functions
// https://firebase.google.com/docs/functions/get-started

// exports.helloWorld = onRequest((request, response) => {
//   logger.info("Hello logs!", {structuredData: true});
//   response.send("Hello from Firebase!");
// });
