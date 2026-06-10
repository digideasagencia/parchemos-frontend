const https = require("https");
const functions = require("firebase-functions");
const admin = require("firebase-admin");

if (!admin.apps.length) {
  admin.initializeApp();
}

exports.attractionReverseGeocodeOnAddressChange = functions.firestore
  .document("events/{eventId}")
  .onWrite(async (change, context) => {
    const newData = change.after.data();
    const previousData = change.before.data();

    console.log(
      "Iniciando la función attractionReverseGeocodeOnAddressChange...",
    );

    // Verificar si existe el campo dataPlaceEvent.address.latLng y si el geopoint cambió
    if (
      !newData.dataPlaceEvent?.address?.latLng ||
      (previousData &&
        previousData.dataPlaceEvent?.address?.latLng?.latitude ===
          newData.dataPlaceEvent.address.latLng.latitude &&
        previousData.dataPlaceEvent?.address?.latLng?.longitude ===
          newData.dataPlaceEvent.address.latLng.longitude)
    ) {
      console.log(
        "No se detectaron cambios en dataPlaceEvent.address.latLng o no existe el campo. Terminando la función.",
      );
      return null;
    }

    const lat = newData.dataPlaceEvent.address.latLng.latitude;
    const lng = newData.dataPlaceEvent.address.latLng.longitude;
    const apiKey = "AIzaSyBT3wYRvF7CAFcy7y6kICKyKGEhIZamQbs";

    const url = `https://maps.googleapis.com/maps/api/geocode/json?latlng=${lat},${lng}&key=${apiKey}`;
    console.log(
      `Latitud: ${lat}, Longitud: ${lng}, URL de la solicitud: ${url}`,
    );

    try {
      // Solicitud HTTP a la API de Google Maps Geocoding
      const response = await new Promise((resolve, reject) => {
        https
          .get(url, (res) => {
            let data = "";
            res.on("data", (chunk) => {
              data += chunk;
            });
            res.on("end", () => resolve(JSON.parse(data)));
          })
          .on("error", (err) => reject(err));
      });

      const results = response.results;
      console.log("Resultados de la geocodificación inversa:", results);

      if (!results || results.length === 0) {
        console.log("No se encontraron resultados de geocodificación inversa.");
        return null;
      }

      // Extraer la información de la respuesta
      const addressComponents = results[0].address_components;
      const fullAddress = results[0].formatted_address;

      // Inicializar campos de dirección con valores opcionales
      let name = null;
      let city = null;
      let state = null;
      let country = null;
      let countryCode = null;
      let zipcode = null;

      // Iterar sobre los componentes de dirección y asignar los valores correctos
      for (const component of addressComponents) {
        const types = component.types;

        if (types.includes("route")) {
          name = component.long_name;
          console.log(`Nombre de la calle encontrado: ${name}`);
        }
        if (types.includes("locality")) {
          city = component.long_name;
          console.log(`Ciudad encontrada: ${city}`);
        }
        if (types.includes("administrative_area_level_1")) {
          state = component.long_name;
          console.log(`Estado encontrado: ${state}`);
        }
        if (types.includes("country")) {
          country = component.long_name;
          countryCode = component.short_name;
          console.log(
            `País encontrado: ${country}, Código de país: ${countryCode}`,
          );
        }
        if (types.includes("postal_code")) {
          zipcode = component.long_name;
          console.log(`Código postal encontrado: ${zipcode}`);
        }
      }

      // Normalizar ciudad y estado (minúsculas y sin acentos)
      const normalizeText = (text) =>
        text
          .toLowerCase()
          .normalize("NFD")
          .replace(/[\u0300-\u036f]/g, "");

      city = city ? normalizeText(city) : null;
      state = state ? normalizeText(state) : null;
      console.log(`Ciudad normalizada: ${city}, Estado normalizado: ${state}`);

      // Preparar el objeto de actualización para Firestore
      const addressUpdate = {
        "dataPlaceEvent.address": {
          name: name || "",
          fullAddress: fullAddress || "",
          city: city || "",
          state: state || "",
          country: country || "",
          countryCode: countryCode || "",
          zipcode: zipcode || "",
        },
      };

      // Actualizar el documento en Firestore
      console.log(
        "Actualizando el documento en Firestore con los datos de dirección...",
      );
      await change.after.ref.update(addressUpdate);
      console.log("Dirección actualizada exitosamente:", addressUpdate);
    } catch (error) {
      console.error("Error en la geocodificación inversa:", error);
    }

    return null;
  });
