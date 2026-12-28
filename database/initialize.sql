
-- =====================================================
-- TABLE : BRONZE_REF_VEHICLES
-- =====================================================

CREATE TABLE IF NOT EXISTS bronze_ref_vehicles (
    "Masse_OM_Max" INTEGER,
    "Conso_vitesse_mixte_Max" DOUBLE PRECISION,
    "Essai_CO2_type_1" DOUBLE PRECISION,
    "Groupe" VARCHAR(50),
    "CO2_vitesse_mixte_Min" DOUBLE PRECISION,
    "Cylindrée" INTEGER,
    "Conso_basse_vitesse_Max" DOUBLE PRECISION,
    "Bonus-Malus" VARCHAR(50),
    "Puissance_fiscale" INTEGER,
    "Energie" VARCHAR(50),
    "CO2_basse_vitesse_Min" DOUBLE PRECISION,
    "Modèle" VARCHAR(50),
    "Libellé_modèle" VARCHAR(50),
    "Essai_HC" DOUBLE PRECISION,
    "Conso_vitesse_mixte_Min" DOUBLE PRECISION,
    "Type_de_boite" VARCHAR(50),
    "CO2_vitesse_mixte_Max" DOUBLE PRECISION,
    "Puissance_maximale" INTEGER,
    "CO2_moyenne_vitesse_Min" DOUBLE PRECISION,
    "Carrosserie" VARCHAR(50),
    "CO2_basse_vitesse_Max" DOUBLE PRECISION,
    "Gamme" VARCHAR(50),
    "CO2_T-haute_vitesse_Min" DOUBLE PRECISION,
    "Nombre_rapports" INTEGER,
    "Barème_Bonus-Malus" INTEGER,
    "Essai_particules" DOUBLE PRECISION,
    "Conso_haute_vitesse_Max" DOUBLE PRECISION,
    "_i" INTEGER PRIMARY KEY,
    "Description_Commerciale" VARCHAR(200),
    "Conso_T-haute_vitesse_Max" DOUBLE PRECISION,
    "CO2_haute_vitesse_Max" DOUBLE PRECISION,
    "CO2_T-haute_vitesse_Max" DOUBLE PRECISION,
    "CO2_moyenne_vitesse_Max" DOUBLE PRECISION,
    "Masse_OM_Min" INTEGER,
    "Conso_moyenne_vitesse_Max" DOUBLE PRECISION,
    "Conso_basse_vitesse_Min" DOUBLE PRECISION,
    "Marque" VARCHAR(50),
    "Rapport_poids-puissance" DOUBLE PRECISION,
    "_rand" INTEGER,
    "Poids_à_vide" INTEGER,
    "Conso_moyenne_vitesse_Min" DOUBLE PRECISION,
    "Conso_haute_vitesse_Min" DOUBLE PRECISION,
    "Essai_Nox" DOUBLE PRECISION,
    "Conso_T-haute_vitesse_Min" DOUBLE PRECISION,
    "CO2_haute_vitesse_Min" DOUBLE PRECISION,
    "Prix_véhicule" INTEGER,
    "_score" INTEGER,
    "_id" VARCHAR(100),
    "Puissance_nominale_électrique" DOUBLE PRECISION,
    "Autonomie_elec_Max" DOUBLE PRECISION,
    "Autonomie_elec_urbain_Max" DOUBLE PRECISION,
    "Conso_elec_Max" DOUBLE PRECISION,
    "Essai_HCNox" DOUBLE PRECISION,
    "Conso_elec_Min" DOUBLE PRECISION,
    "Autonomie_elec_urbain_Min" DOUBLE PRECISION,
    "Autonomie_elec_Min" DOUBLE PRECISION
);


-- =====================================================
-- TABLE : BRONZE_FACT_PETROL
-- =====================================================

CREATE TABLE IF NOT EXISTS bronze_fact_petrol (
    "timestamp" TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
    "id" INTEGER,
    "latitude" DOUBLE PRECISION,
    "longitude" DOUBLE PRECISION,
    "cp" INTEGER,
    "pop" VARCHAR(1),
    "adresse" VARCHAR(100),
    "ville" VARCHAR(100),

    "gazole_maj" TIMESTAMP WITH TIME ZONE,
    "gazole_prix" DOUBLE PRECISION,
    "sp95_maj" TIMESTAMP WITH TIME ZONE,
    "sp95_prix" DOUBLE PRECISION,
    "e85_maj" TIMESTAMP WITH TIME ZONE,
    "e85_prix" DOUBLE PRECISION,
    "gplc_maj" TIMESTAMP WITH TIME ZONE,
    "gplc_prix" DOUBLE PRECISION,
    "e10_maj" TIMESTAMP WITH TIME ZONE,
    "e10_prix" DOUBLE PRECISION,

    "sp98_maj" TIMESTAMP WITH TIME ZONE,
    "sp98_prix" DOUBLE PRECISION,

    "e10_rupture_debut" TIMESTAMP WITH TIME ZONE,
    "e10_rupture_type" VARCHAR(50),
    "sp98_rupture_debut" TIMESTAMP WITH TIME ZONE,
    "sp98_rupture_type" VARCHAR(50),
    "sp95_rupture_debut" TIMESTAMP WITH TIME ZONE,
    "sp95_rupture_type" VARCHAR(50),
    "e85_rupture_debut" TIMESTAMP WITH TIME ZONE,
    "e85_rupture_type" VARCHAR(50),
    "gplc_rupture_debut" TIMESTAMP WITH TIME ZONE,
    "gplc_rupture_type" VARCHAR(50),
    "gazole_rupture_debut" TIMESTAMP WITH TIME ZONE,
    "gazole_rupture_type" VARCHAR(50),

    "carburants_disponibles" VARCHAR(100),
    "carburants_indisponibles" VARCHAR(100),
    "carburants_rupture_temporaire" VARCHAR(100),
    "carburants_rupture_definitive" VARCHAR(100),

    "horaires_automate_24_24" VARCHAR(3),
    "services_service" VARCHAR(500),
    "departement" VARCHAR(100),
    "code_departement" VARCHAR(2),
    "region" VARCHAR(100),
    "code_region" VARCHAR(2),
    "horaires_jour" VARCHAR(500)
);


-- =====================================================
-- NETTOYAGE : CONSERVATION DES 15 DERNIERS JOURS
-- =====================================================

DELETE FROM bronze_fact_petrol
WHERE "timestamp" < CURRENT_TIMESTAMP - INTERVAL '15 days';
