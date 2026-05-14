<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Smartphone;

class SmartphoneController extends Controller
{
    private const MAX_HARGA = '999999999999.99';

    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return response()->json(Smartphone::all());
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $data = $request->validate($this->rules());

        return response()->json(Smartphone::create($data), 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(Smartphone $smartphone)
    {
        return $smartphone;
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, Smartphone $smartphone)
    {
        $data = $request->validate($this->rules(true));

        $smartphone->update($data);

        return response()->json($smartphone);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy(Smartphone $smartphone)
    {
        $smartphone->delete();
        return response()->json(['message' => 'Berhasil dihapus']);
    }

    private function rules(bool $isUpdate = false): array
    {
        $required = $isUpdate ? ['sometimes', 'required'] : ['required'];

        return [
            'nama_hp' => [...$required, 'string', 'max:255'],
            'harga' => [...$required, 'numeric', 'min:0', 'max:' . self::MAX_HARGA],
            'ram' => [...$required, 'numeric', 'min:0'],
            'kamera' => [...$required, 'numeric', 'min:0'],
            'baterai' => [...$required, 'numeric', 'min:0'],
        ];
    }

    public function hitungDanSimpanVikor()
    {
        $data = Smartphone::all();
        if ($data->isEmpty()) return response()->json(['message' => 'Data kosong'], 404);

        $w = [0.4, 0.25, 0.2, 0.15]; // Bobot

        // 1. Cari f* (Terbaik) dan f- (Terburuk)
        $fStar = [
            'harga' => $data->min('harga'),
            'ram' => $data->max('ram'),
            'kamera' => $data->max('kamera'),
            'baterai' => $data->max('baterai')
        ];

        $fMin = [
            'harga' => $data->max('harga'),
            'ram' => $data->min('ram'),
            'kamera' => $data->min('kamera'),
            'baterai' => $data->min('baterai')
        ];

        $listS = [];
        $listR = [];
        $tempResults = [];

        // 2. Hitung S dan R
        foreach ($data as $hp) {
            $sHarga = 0.4 * ($hp->harga - $fStar['harga']) / (max($fMin['harga'] - $fStar['harga'], 1));
            $sRam = 0.25 * ($fStar['ram'] - $hp->ram) / (max($fStar['ram'] - $fMin['ram'], 1));
            $sKamera = 0.2 * ($fStar['kamera'] - $hp->kamera) / (max($fStar['kamera'] - $fMin['kamera'], 1));
            $sBaterai = 0.15 * ($fStar['baterai'] - $hp->baterai) / (max($fStar['baterai'] - $fMin['baterai'], 1));

            $sTotal = $sHarga + $sRam + $sKamera + $sBaterai;
            $rMax = max($sHarga, $sRam, $sKamera, $sBaterai);

            $tempResults[] = [
                'id' => $hp->id,
                'nama' => $hp->nama_hp,
                's' => $sTotal,
                'r' => $rMax
            ];

            $listS[] = $sTotal;
            $listR[] = $rMax;
        }

        // 3. Hitung Q
        $sStar = min($listS);
        $sMin = max($listS);
        $rStar = min($listR);
        $rMin = max($listR);

        foreach ($tempResults as &$res) {
            $res['q'] = 0.5 * ($res['s'] - $sStar) / (max($sMin - $sStar, 0.0001)) +
                0.5 * ($res['r'] - $rStar) / (max($rMin - $rStar, 0.0001));
        }

        // 1. Urutkan dulu datanya berdasarkan Q (terkecil ke terbesar)
        usort($tempResults, fn($a, $b) => $a['q'] <=> $b['q']);

        // 2. Kosongkan tabel hasil lama
        \DB::table('vikor_results')->truncate();

        // 3. Loop untuk simpan dan BERI NILAI RANKING ke array response
        foreach ($tempResults as $index => &$res) {
            $rank = $index + 1;

            // Simpan ke database
            \DB::table('vikor_results')->insert([
                'smartphone_id' => $res['id'],
                'nilai_s' => $res['s'],
                'nilai_r' => $res['r'],
                'nilai_q' => $res['q'],
                'ranking' => $rank,
                'created_at' => now(),
            ]);

            // PENTING: Masukkan nilai rank ke array agar Flutter bisa membacanya
            $res['ranking'] = $rank;
        }

        // 4. Return data yang sudah ada field 'ranking'-nya
        return response()->json($tempResults);
    }

    public function hitungDanSimpanWP()
    {
        $data = Smartphone::all();
        if ($data->isEmpty()) return response()->json(['message' => 'Data kosong'], 404);

        // Bobot: Harga(-0.4), RAM(0.25), Kamera(0.2), Baterai(0.15)
        $w = ['harga' => -0.4, 'ram' => 0.25, 'kamera' => 0.2, 'baterai' => 0.15];

        $totalS = 0;
        $tempResults = [];

        // 1. Hitung Vektor S
        foreach ($data as $item) {
            $s = pow($item->harga, $w['harga']) *
                pow($item->ram, $w['ram']) *
                pow($item->kamera, $w['kamera']) *
                pow($item->baterai, $w['baterai']);

            $tempResults[] = [
                'id' => $item->id,
                'nama' => $item->nama_hp,
                's' => $s
            ];
            $totalS += $s;
        }

        // 2. Hitung Vektor V & Sorting
        foreach ($tempResults as &$res) {
            $res['v'] = $res['s'] / $totalS;
        }

        // Urutkan dari V terbesar (Juara 1)
        usort($tempResults, fn($a, $b) => $b['v'] <=> $a['v']);

        // 3. Simpan ke Database
        \DB::table('wp_results')->truncate();
        foreach ($tempResults as $index => &$res) {
            $rank = $index + 1;
            \DB::table('wp_results')->insert([
                'smartphone_id' => $res['id'],
                'nilai_s' => $res['s'],
                'nilai_v' => $res['v'],
                'ranking' => $rank,
                'created_at' => now(),
            ]);
            $res['ranking'] = $rank; // Masukkan rank agar terkirim ke Flutter
        }

        return response()->json($tempResults);
    }
    public function bandingkanMetode()
    {
        if (\DB::table('wp_results')->count() === 0) {
            $this->hitungDanSimpanWP();
        }

        if (\DB::table('vikor_results')->count() === 0) {
            $this->hitungDanSimpanVikor();
        }

        $wpResults = \DB::table('wp_results')
            ->join('smartphones', 'wp_results.smartphone_id', '=', 'smartphones.id')
            ->select(
                'smartphones.id',
                'smartphones.nama_hp',
                'wp_results.ranking as rank_wp'
            )
            ->orderBy('wp_results.ranking')
            ->get();

        $vikorResults = \DB::table('vikor_results')
            ->select('smartphone_id', 'ranking as rank_vikor')
            ->get()
            ->keyBy('smartphone_id');

        if ($wpResults->isEmpty() || $vikorResults->isEmpty()) {
            return response()->json([
                'message' => 'Data hasil WP/VIKOR kosong. Jalankan proses hitung terlebih dahulu.',
            ], 404);
        }

        $perbandingan = [];
        $totalD2 = 0;

        foreach ($wpResults as $wp) {
            $vikor = $vikorResults->get($wp->id);
            if (!$vikor) {
                continue;
            }

            $rankWp = (int) $wp->rank_wp;
            $rankVikor = (int) $vikor->rank_vikor;
            $d = $rankWp - $rankVikor;
            $d2 = pow($d, 2);
            $totalD2 += $d2;

            $perbandingan[] = [
                'nama' => $wp->nama_hp,
                'wp' => $rankWp,
                'vikor' => $rankVikor,
                'selisih' => abs($d),
            ];
        }

        $n = count($perbandingan);
        $koefisien = $n > 1 ? 1 - ((6 * $totalD2) / ($n * (pow($n, 2) - 1))) : 1;

        return response()->json([
            'data' => $perbandingan,
            'spearman' => round($koefisien, 4),
            'kategori' => $this->kategoriSpearman($koefisien),
        ]);
    }

    private function kategoriSpearman(float $koefisien): string
    {
        if ($koefisien >= 0.8) return 'Sangat Kuat (Konsisten)';
        if ($koefisien >= 0.6) return 'Kuat';
        if ($koefisien >= 0.4) return 'Cukup';
        return 'Lemah (Hasil Berbeda Jauh)';
    }

    public function getVikorRanking()
    {
        $data = \DB::table('vikor_results')
            ->join('smartphones', 'vikor_results.smartphone_id', '=', 'smartphones.id')
            ->select(
                'smartphones.nama_hp',
                'vikor_results.nilai_q as skor',
                'vikor_results.ranking'
            )
            ->orderBy('vikor_results.ranking')
            ->get();

        return response()->json($data);
    }

    public function getWpRanking()
    {
        $data = \DB::table('wp_results')
            ->join('smartphones', 'wp_results.smartphone_id', '=', 'smartphones.id')
            ->select(
                'smartphones.nama_hp',
                'wp_results.nilai_v as skor',
                'wp_results.ranking'
            )
            ->orderBy('wp_results.ranking')
            ->get();

        return response()->json($data);
    }
}
