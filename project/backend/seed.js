import 'dotenv/config';
import fs from 'fs';
import { createClient } from '@supabase/supabase-js';

const supabase = createClient(process.env.SUPABASE_URL, process.env.SUPABASE_SERVICE_KEY);

// ----------- READ JSON FILES -----------
const gwaterRaw = fs.readFileSync('./GWATERLVL.json', 'utf-8');
const allData = JSON.parse(gwaterRaw);

const rainRaw = fs.readFileSync('./RainF.json', 'utf-8');
const rainData = JSON.parse(rainRaw);

// ----------- HELPER FUNCTIONS -----------
const districtKey = (it) => `${(it.district ?? it.districtName ?? 'Unknown')}-${(it.state ?? 'Unknown')}`;

async function seedDatabase() {
  try {
    // ---------- 1. DISTRICTS ----------
    const districtMapInput = new Map();
    allData.forEach((item) => {
      const key = districtKey(item);
      if (!districtMapInput.has(key)) {
        districtMapInput.set(key, {
          district_name: item.district ?? item.districtName ?? 'Unknown',
          state: item.state ?? 'Unknown',
        });
      }
    });

    const districtsPayload = Array.from(districtMapInput.values());
    const { data: insertedDistricts, error: districtError } = await supabase
      .from('districts')
      .upsert(districtsPayload, {
        onConflict: ['district_name', 'state'],
        ignoreDuplicates: true
      })
      .select();

    if (districtError) throw districtError;

    const districtMap = new Map();
    insertedDistricts.forEach((d) => {
      const key = `${d.district_name}-${d.state}`;
      districtMap.set(key, d.district_id);
    });

    // ---------- 2. STATIONS ----------
    const stationMapInput = new Map();
    allData.forEach((item) => {
      const stationName = item.stationName ?? item.description ?? `station-${Math.random().toString(36).substr(2,6)}`;
      const dKey = districtKey(item);
      const sKey = `${stationName}__${dKey}`;
      if (!stationMapInput.has(sKey)) {
        stationMapInput.set(sKey, {
          station_name: stationName,
          district_id: districtMap.get(dKey) ?? null,
          latitude: item.latitude ?? null,
          longitude: item.longitude ?? null,
          aquifer_type: item.wellAquiferType ?? null,
          specific_yield: null,
          station_status: item.stationStatus ?? null,
          station_type: item.stationType ?? null,
          agency_name: item.agencyName ?? null,
          data_acquisition_mode: item.dataAcquisitionMode ?? null,
          well_type: item.wellType ?? null,
          well_depth: item.wellDepth ?? null
        });
      }
    });

    const stationsPayload = Array.from(stationMapInput.values());
    const { data: insertedStations, error: stationError } = await supabase
      .from('stations')
      .upsert(stationsPayload, {
        onConflict: ['station_name', 'district_id'],
        ignoreDuplicates: true
      })
      .select();

    if (stationError) throw stationError;

    const stationMap = new Map();
    insertedStations.forEach((s) => {
      stationMap.set(s.station_name, s.station_id);
    });

    // ---------- 3. WATER LEVELS ----------
    const waterLevelsPayload = allData.map((item) => {
      let ts = null;
      if (item.dataTime && item.dataTime.year) {
        ts = new Date(
          item.dataTime.year,
          (item.dataTime.monthValue ?? 1) - 1,
          item.dataTime.dayOfMonth ?? 1,
          item.dataTime.hour ?? 0,
          item.dataTime.minute ?? 0,
          item.dataTime.second ?? 0
        ).toISOString();
      } else if (item.timestamp) {
        ts = new Date(item.timestamp).toISOString();
      }

      const stationName = item.stationName ?? item.description ?? null;
      const station_id = stationName ? stationMap.get(stationName) ?? null : null;

      return {
        station_id,
        timestamp: ts,
        water_level: item.dataValue ?? null,
        rainfall: item.rainfall ?? null,
        temperature: item.temperature ?? null,
        season: null
      };
    });

    const { error: wlError } = await supabase
      .from('water_levels')
      .upsert(waterLevelsPayload, {
        onConflict: ['station_id', 'timestamp'],
        ignoreDuplicates: true
      });

    if (wlError) throw wlError;

    // ---------- 4. RAINFALL ----------
    const rainfallMap = new Map();

    rainData.forEach((item) => {
      let ts = null;
      if (item.dataTime?.year) {
        ts = new Date(
          item.dataTime.year,
          (item.dataTime.monthValue ?? 1) - 1,
          item.dataTime.dayOfMonth ?? 1,
          item.dataTime.hour ?? 0,
          item.dataTime.minute ?? 0,
          item.dataTime.second ?? 0
        ).toISOString();
      } else if (item.timestamp) {
        ts = new Date(item.timestamp).toISOString();
      }

      if (!ts) return;
      const key = `${item.stationCode}-${ts}`;
      if (!rainfallMap.has(key)) {
        rainfallMap.set(key, {
          station_code: item.stationCode,
          station_name: item.stationName ?? null,
          state: item.state ?? 'Unknown',
          district: item.district ?? 'Unknown',
          data_time: ts,
          rainfall_mm: item.dataValue ?? 0
        });
      }
    });

    const rainfallPayload = Array.from(rainfallMap.values());
    const { error: rainfallError } = await supabase
      .from('rainfall')
      .upsert(rainfallPayload, {
        onConflict: ['station_code', 'data_time'],
        ignoreDuplicates: true
      });

    if (rainfallError) throw rainfallError;

    console.log('🎉 Seed completed successfully:', {
      districts: insertedDistricts?.length,
      stations: insertedStations?.length,
      water_levels: waterLevelsPayload.length,
      rainfall: rainfallPayload.length
    });

  } catch (err) {
    console.error('❌ Seeding failed:', err);
  }
}

seedDatabase();
