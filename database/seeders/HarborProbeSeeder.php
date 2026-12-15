<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/**
 * Seeder for the Harbor PR #162 live test. No Faker, so it runs after
 * `composer install --no-dev` (the sample's default DatabaseSeeder uses User::factory(),
 * which needs fakerphp/faker from require-dev).
 */
class HarborProbeSeeder extends Seeder
{
    public function run(): void
    {
        DB::table('harbor_probe')->insert(['label' => 'seeded']);
    }
}
