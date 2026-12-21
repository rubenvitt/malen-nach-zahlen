import Foundation

/// A themed set of motifs, one row in the gallery.
/// Assets are named `pack-<id>-NN` in the order of the titles.
struct MotifPack: Identifiable, Sendable {
    let id: String
    let title: String
    let motifs: [Motif]

    private init(_ id: String, _ title: String, _ titles: [String]) {
        self.id = id
        self.title = title
        motifs = titles.enumerated().map { index, title in
            Motif(id: "pack-\(id)-" + String(format: "%02d", index + 1), title: title)
        }
    }

    static let all = [
        MotifPack("winter", String(localized: "Gemütlicher Winter"), [
            String(localized: "Schneekugel"),
            String(localized: "Zimtschnecken"),
            String(localized: "Kaffeeecke"),
            String(localized: "Winterbäckerei"),
        ]),
        MotifPack("christmas", String(localized: "Weihnachten"), [
            String(localized: "Weihnachtsdorf im Schnee"),
            String(localized: "Weihnachtsmann im Schlitten"),
            String(localized: "Weihnachtsmann am Kamin"),
            String(localized: "Hütte im Lichterglanz"),
            String(localized: "Weihnachtsmarkt"),
            String(localized: "Christbaumkugeln"),
            String(localized: "Rentier im Winterwald"),
            String(localized: "Adventskranz"),
        ]),
        MotifPack("wildlife", String(localized: "Wilde Tiere"), [
            String(localized: "Tiger im Dschungel"),
            String(localized: "Hirsch im Morgennebel"),
            String(localized: "Uhu vor dem Vollmond"),
            String(localized: "Wolf im Winterwald"),
            String(localized: "Flamingos in der Lagune"),
            String(localized: "Elefant im Abendrot"),
            String(localized: "Pfau im Garten"),
            String(localized: "Tukan im Regenwald"),
            String(localized: "Schneeleopard im Himalaya"),
            String(localized: "Eisvogel am Fluss"),
            String(localized: "Rotfuchs im Buchenwald"),
            String(localized: "Eichhörnchen mit Haselnuss"),
            String(localized: "Braunbär am Fluss"),
            String(localized: "Löwe in der Savanne"),
            String(localized: "Blaumeise im Kirschbaum"),
            String(localized: "Feldhase im Löwenzahn"),
        ]),
        MotifPack("botanical", String(localized: "Botanik"), [
            String(localized: "Paradiesvogelblumen"),
            String(localized: "Pfingstrosen"),
            String(localized: "Wildblumenwiese"),
            String(localized: "Kakteen und Sukkulenten"),
            String(localized: "Gewächshaus"),
            String(localized: "Protea-Strauß"),
            String(localized: "Seerosenteich"),
            String(localized: "Sonnenblumenfeld"),
            String(localized: "Zimmerpflanzenregal"),
            String(localized: "Wildblumen auf dem Tisch"),
            String(localized: "Frühlingsstrauß am Fenster"),
            String(localized: "Pfingstrosen vor Lavendel"),
            String(localized: "Sonnenblumen in der Kanne"),
            String(localized: "Herbststrauß"),
            String(localized: "Flieder im Bauerngarten"),
            String(localized: "Strandstrauß in den Dünen"),
            String(localized: "Rosenstrauß in der Glasvase"),
        ]),
        MotifPack("landscapes", String(localized: "Landschaften"), [
            String(localized: "Felstürme im Morgenrot"),
            String(localized: "Vulkan in der Nacht"),
            String(localized: "Regenbogenberge"),
            String(localized: "Gletschersee in den Alpen"),
            String(localized: "Polarlichter über den Bergen"),
            String(localized: "Canyon im Abendlicht"),
            String(localized: "Reisterrassen im Morgennebel"),
            String(localized: "Wasserfall im Regenwald"),
            String(localized: "Bergsee im Morgenlicht"),
            String(localized: "Weg durch den Buchenwald"),
            String(localized: "Blühende Heide"),
            String(localized: "Flusstal im Herbst"),
            String(localized: "Almwiese mit Heustadel"),
            String(localized: "Fjord im Sommer"),
        ]),
        MotifPack("seasons", String(localized: "Jahreszeiten"), [
            String(localized: "Herbstallee im Nebel"),
            String(localized: "Hasenglöckchenwald"),
            String(localized: "Entenfamilie im Frühling"),
            String(localized: "Igel zwischen Krokussen"),
            String(localized: "Verschneite Hütte im Winter"),
            String(localized: "Mohnfeld im Sommer"),
            String(localized: "Kürbisernte im Herbst"),
            String(localized: "Rotkehlchen im Schnee"),
            String(localized: "Apfelblüte auf der Wiese"),
        ]),
        MotifPack("coast", String(localized: "Küsten & Strände"), [
            String(localized: "Felsnadeln im Abendrot"),
            String(localized: "Weiße Kreidefelsen"),
            String(localized: "Bohlenweg durch die Dünen"),
            String(localized: "Strandkörbe an der Ostsee"),
            String(localized: "Bunte Strandhäuschen"),
            String(localized: "Fischerboote in der Felsenbucht"),
            String(localized: "Gezeitentümpel mit Seesternen"),
        ]),
        MotifPack("countryside", String(localized: "Landleben"), [
            String(localized: "Zypressenweg zum Landgut"),
            String(localized: "Weinberg im Herbst"),
            String(localized: "Windmühle im Tulpenfeld"),
            String(localized: "Cottage-Garten"),
            String(localized: "Schafe auf der Weide"),
            String(localized: "Heuballen im Sonnenuntergang"),
            String(localized: "Apfelernte im Obstgarten"),
            String(localized: "Rote Scheune mit Hühnern"),
        ]),
        MotifPack("travel", String(localized: "Fernweh"), [
            String(localized: "Küstendorf im Abendlicht"),
            String(localized: "Hütte am Bergsee"),
            String(localized: "Kanal in der Lagunenstadt"),
            String(localized: "Wüstenhighway"),
            String(localized: "Tropischer Strand"),
            String(localized: "Fischerhütten am Fjord"),
            String(localized: "Lavendelfelder"),
            String(localized: "Weißes Inseldorf"),
            String(localized: "Herbstgarten mit Pagode"),
        ]),
        MotifPack("japan", String(localized: "Japan"), [
            String(localized: "Vulkan zur Kirschblüte"),
            String(localized: "Koi-Teich"),
            String(localized: "Kraniche im Flug"),
            String(localized: "Torii im Abendrot"),
            String(localized: "Pagode im Herbstlaub"),
            String(localized: "Große Welle"),
            String(localized: "Bambushain"),
            String(localized: "Teehaus im Garten"),
        ]),
        MotifPack("mystic", String(localized: "Mystik & Mond"), [
            String(localized: "Mondspinner und Kristalle"),
            String(localized: "Mondphasen über dem See"),
            String(localized: "Sonne und Mond"),
            String(localized: "Rabe im Vollmond"),
            String(localized: "Stern über dem Seerosenteich"),
            String(localized: "Kristalle im Mondlicht"),
        ]),
        MotifPack("tattoo", String(localized: "Old-School-Tattoo"), [
            String(localized: "Schwalbe mit Rosen"),
            String(localized: "Anker mit Tau"),
            String(localized: "Dreimaster auf hoher See"),
            String(localized: "Schwarzer Panther"),
            String(localized: "Schlange und Rose"),
        ]),
        MotifPack("ocean", String(localized: "Unterwasserwelt"), [
            String(localized: "Meeresschildkröte am Riff"),
            String(localized: "Quallenschwarm"),
            String(localized: "Buckelwal mit Kalb"),
            String(localized: "Oktopus am Meeresgrund"),
            String(localized: "Seepferdchen im Seegras"),
            String(localized: "Versunkenes Schiffswrack"),
        ]),
        MotifPack("space", String(localized: "Retro-Weltraum"), [
            String(localized: "Rakete vor dem Ringplaneten"),
            String(localized: "Raketenstart"),
            String(localized: "Astronaut auf dem Mond"),
            String(localized: "Raumstation im Orbit"),
        ]),
        MotifPack("planes", String(localized: "Flugzeuge"), [
            String(localized: "Propellerliner im Abendrot"),
            String(localized: "Wasserflugzeug in der Lagune"),
            String(localized: "Jet beim Abheben"),
        ]),
        MotifPack("dinos", String(localized: "Dinos & Drachen"), [
            String(localized: "Kleiner T-Rex im Dschungel"),
            String(localized: "Triceratops-Familie"),
            String(localized: "Langhals am See"),
            String(localized: "Flugsaurier über dem Vulkan"),
            String(localized: "Stegosaurus im Abendrot"),
            String(localized: "Dino-Baby schlüpft"),
            String(localized: "Drache auf dem Burgturm"),
            String(localized: "Einhorn unterm Regenbogen"),
        ]),
    ]
}
