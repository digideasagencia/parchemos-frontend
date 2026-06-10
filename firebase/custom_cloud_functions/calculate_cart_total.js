const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (!admin.apps.length) {
  admin.initializeApp();
}

exports.calculateCartTotal = functions.https.onRequest(async (req, res) => {
  try {
    // Verificar que el método sea POST
    if (req.method !== "POST") {
      return res.status(405).send("Método no permitido. Usa POST.");
    }

    // Extraer datos del cuerpo de la solicitud
    const { uidStore, uidItems } = req.body;

    // Validar parámetros
    if (!uidStore || !Array.isArray(uidItems) || uidItems.length === 0) {
      return res
        .status(400)
        .send("Faltan parámetros necesarios o el formato es incorrecto.");
    }

    const db = admin.firestore();
    let total = 0.0;

    // Iterar sobre los IDs de los items y sumar los precios
    for (const uidItem of uidItems) {
      const itemRef = db
        .collection("stores")
        .doc(uidStore)
        .collection("items")
        .doc(uidItem);
      const itemDoc = await itemRef.get();

      if (!itemDoc.exists) {
        console.warn(
          `El documento con ID: ${uidItem} no existe en la tienda: ${uidStore}`,
        );
        continue; // Saltar si el documento no existe
      }

      const itemData = itemDoc.data();
      const price = itemData?.price;

      if (typeof price === "number") {
        total += price; // Sumar el precio si existe y es un número
      } else {
        console.warn(
          `El campo "price" no es válido o no existe en el documento: ${uidItem}`,
        );
      }
    }

    // Devolver el total como respuesta
    res.status(200).json({ total });
  } catch (error) {
    console.error("Error al calcular el total del carrito:", error);
    res.status(500).send("Error al calcular el total del carrito.");
  }
});
