let map;

function initMap() {
    
    map = new google.maps.Map(document.getElementById("map"), {
        zoom: 12, 
        center: { lat: 23.685, lng: 90.356 }, 
    });

    

    initAutocomplete();
}



function initAutocomplete() {
    const originInput = document.getElementById("originautocomplete");
    const destinationInput = document.querySelector(".destinationautocomplete");

    const originAutocomplete = new google.maps.places.Autocomplete(
        originInput,
        {
            fields: ["place_id", "geometry", "name"],
        }
    );

    const destinationAutocomplete = new google.maps.places.Autocomplete(
        destinationInput,
        {
            fields: ["place_id", "geometry", "name"],
        }
    );

    originAutocomplete.addListener("place_changed", () => {
        const place = originAutocomplete.getPlace();
        if (!place.geometry) {
            alert("No details available for input: '" + place.name + "'");
            return;
        }
    });

    destinationAutocomplete.addListener("place_changed", () => {
        const place = destinationAutocomplete.getPlace();
        if (!place.geometry) {
            alert("No details available for input: '" + place.name + "'");
            return;
        }
    });
}

function calculateDistances() {
    const origin = document.getElementById("originautocomplete").value;
    const destination = document.getElementById(
        "destinationautocomplete"
    ).value;

    if (!origin || !destination) {
        alert("Please enter both origin and destination!");
        return;
    }

    const directionsService = new google.maps.DirectionsService();
    const directionsRenderer = new google.maps.DirectionsRenderer({
        draggable: true,
        map,
        panel: document.getElementById("panel"),
    });

    directionsRenderer.addListener("directions_changed", () => {
        const directions = directionsRenderer.getDirections();
        if (directions) {
            computeTotalDistance(directions);
        }
    });

    displayRoute(origin, destination, directionsService, directionsRenderer);
}

function displayRoute(origin, destination, service, display) {
    service
        .route({
            origin: origin,
            destination: destination,
            travelMode: google.maps.TravelMode.DRIVING,
            avoidTolls: false,
        })
        .then((result) => {
            display.setDirections(result);
        })
        .catch((error) => {
            if (error.code === "ZERO_RESULTS") {
                alert(
                    "No route could be found between the selected locations. Try refining your search."
                );
            } else {
                alert("Could not display directions: " + error.message);
            }
        });
}

function computeTotalDistance(result) {
    let total = 0;
    const myroute = result.routes[0];

    if (!myroute) return;

    myroute.legs.forEach((leg) => {
        total += leg.distance.value;
    });

    document.getElementById("recommendedDistance").innerText =
        (total / 1000).toFixed(2) + " km";

    // Mock example for the longest distance
    document.getElementById("longestDistance").innerText =
        ((total + 50000) / 1000).toFixed(2) + " km";

    document.getElementById("total").innerText =
        (total / 1000).toFixed(2) + " km";
}
