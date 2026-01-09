<?php

namespace App\Http\Controllers;

use App\Models\Tenant;
use Illuminate\Http\Request;
use Exception;
use Illuminate\Support\Facades\Artisan;

class TenantController extends Controller {

    protected $centralDomain;
    protected $cwpApiDomain;
    protected $cwpWebDomain;
    protected $cwpApiDomainUser;
    protected $cwpWebDomainUser;
    protected $vultrIp;
    protected $vultrApiKey;
    protected $cwpApiKey;
    protected $cwpServer;

    public function __construct() {
        //* Central
        $this->centralDomain = env( 'TENANCY_CENTRAL_DOMAIN', 'localhost' );
        //* Vultr
        $this->vultrIp = config( 'services.vultr.ip', '149.56.24.85' );
        $this->vultrApiKey = config( 'services.vultr.key' );
        //* CWP
        $this->cwpApiDomain = config( 'services.cwp.api_domain' );
        $this->cwpWebDomain = config( 'services.cwp.webapp_domain' );
        $this->cwpApiDomainUser = config( 'services.cwp.api_domain_user' );
        $this->cwpWebDomainUser = config( 'services.cwp.webapp_domain_user' );
        //* CWP Server
        $this->cwpServer = config( 'services.vultr.ip', '149.56.24.85' );
        $this->cwpApiKey = config( 'services.cwp.apiKey' );
    }

    /**
    * Display a listing of the resource.
    *
    * @return \Illuminate\Http\Response
    */

    public function index() {
        abort( 401 );
    }

    /**
    * Show the form for creating a new resource.
    *
    * @return \Illuminate\Http\Response
    */

    public function create() {
        abort( 401 );
    }

    /**
    * @group tenancy
    *
    * Store a newly created resource in storage.
    *
    * @bodyParam name string Name for instance and subdomain
    * @return \Illuminate\Http\Response
    */

    public function store( Request $request ) {
        try {
            $validatedData = $request->validate( [
                'name' => 'required',
            ] );

            $tenant = Tenant::create( [
                'id' => $request->name,
            ] );

            if ( ! $tenant ) {
                throw new Exception( 'Tenant not created :(', 400 );
            }

            $apiDomain = 'localhost';
            $domain = "{$request->name}.{$apiDomain}";
            $tenant->domains()->create( [ 'domain' => $domain ] );

            Artisan::call( 'tenants:migrate', [
                '--tenants' => [ $tenant->id ],
            ] );

            tenancy()->initialize( $tenant );
            return response()->json( 'Success', 201 );

        } catch ( Exception $e ) {
            return response()->json(
                [
                    'message' => $e->getMessage(),
                    'method' => __CLASS__ . ' -> ' . __FUNCTION__,
                    'line' => $e->getLine()
                ],
                500
            );
        }
    }

    /**
    * Display the specified resource.
    *
    * @param  \App\Models\Tenant  $tenant
    * @return \Illuminate\Http\Response
    */

    public function show( Tenant $tenant ) {
        abort( 401 );
    }

    /**
    * Show the form for editing the specified resource.
    *
    * @param  \App\Models\Tenant  $tenant
    * @return \Illuminate\Http\Response
    */

    public function edit( Tenant $tenant ) {
        abort( 401 );
    }

    /**
    * Update the specified resource in storage.
    *
    * @param  \Illuminate\Http\Request  $request
    * @param  \App\Models\Tenant  $tenant
    * @return \Illuminate\Http\Response
    */

    public function update( Request $request, Tenant $tenant ) {
        abort( 401 );
    }

    /**
    * Remove the specified resource from storage.
    *
    * @param  \App\Models\Tenant  $tenant
    * @return \Illuminate\Http\Response
    */

    public function destroy( Tenant $tenant ) {
        abort( 401 );
    }
}
