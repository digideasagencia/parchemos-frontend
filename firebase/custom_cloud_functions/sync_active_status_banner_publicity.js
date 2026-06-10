// Importar el trigger onDocumentUpdated desde Firebase Functions v2 para Firestore
const { onDocumentUpdated } = require("firebase-functions/v2/firestore");
// Importar Firebase Admin SDK
const admin = require("firebase-admin");

if (!admin.apps.length) {
  admin.initializeApp();
}

const firestore = admin.firestore();

exports.syncActiveStatusBannerPublicity = onDocumentUpdated(
  "imagesPublicity/{docId}",
  async (event) => {
    // Obtener los datos del documento antes y después de la actualización.
    const beforeData = event.data.oldValue.data();
    const afterData = event.data.value.data();

    // Comprobar si el campo "active" cambió.
    // Si no cambió, se detiene la función.
    if (beforeData.active === afterData.active) {
      console.log(
        "El campo 'active' no ha cambiado, no se realizará ninguna acción.",
      );
      return;
    }

    // Obtener el ID del documento modificado (del path "imagesPublicity/{docId}").
    const docId = event.params.docId;

    // Obtener la referencia del documento modificado.
    const pubDocRef = admin.firestore().doc(`imagesPublicity/${docId}`);

    // Consultar la colección "imagesPublicityGeohash" para encontrar documentos cuya
    // referencia en el campo "refImagePublicityBase" sea igual a la del documento actualizado.
    const querySnapshot = await firestore
      .collection("imagesPublicityGeohash")
      .where("refImagePublicityBase", "==", pubDocRef)
      .get();

    // Si no se encontraron documentos relacionados, se finaliza la función.
    if (querySnapshot.empty) {
      console.log(
        "No se encontraron documentos relacionados en 'imagesPublicityGeohash'.",
      );
      return;
    }

    // Se crea un batch para actualizar todos los documentos encontrados de manera atómica.
    const batch = firestore.batch();

    querySnapshot.forEach((doc) => {
      // Actualizar el campo "isActive" con el mismo valor que "active" del documento actualizado.
      batch.update(doc.ref, { isActive: afterData.active });
    });

    // Ejecutar el batch de actualizaciones.
    await batch.commit();
    console.log(
      `Se han actualizado ${querySnapshot.size} documentos en 'imagesPublicityGeohash' con el valor isActive: ${afterData.active}`,
    );
  },
);
