<?php

namespace cat_address{
class address
{
	//
	static function API_select($api)
	{
		$city_id= $_POST['city_id'];
		$street_id= $_POST['street_id'];
		$building_id= $_POST['building_id'];
		$address_id= $_POST['address_id'];
		//
		$selected= $_POST['selected'];
		$connected= $_POST['connected'];
		if ($connected != '1') $connected= NULL;
		$mountpoint= $_POST['mountpoint'];
		if ($mountpoint != '1') $mountpoint= NULL;
		//
		$city= [];
		$street= [];
		$building= [];
		$address= [];
		//
		if ($selected)
		{
			if ($address_id)
			{
				$result= $api->exec('cat_address.address.get', ['id' => $address_id, 'mountpoint' => $mountpoint, 'shortname' => '1'])['address'];
				if ($result) $building_id= $result['building_id'];
			}
			if ($building_id)
			{
				if ($mountpoint)
				{
					$address= $api->exec('cat_address.address.get', ['building_id' => $building_id, 'mountpoint' => $mountpoint, 'shortname' => '1']);
					foreach ($address['address'] as &$a)
						if ($a['id'] == $address_id) $a['selected']= '1';
				}
				$result= $api->exec('cat_address.building.get', ['id' => $building_id, 'connected' => $connected])['building'];
				if ($result) $street_id= $result['street_id'];
			}
			if ($street_id)
			{
				$building= $api->exec('cat_address.building.get', ['street_id' => $street_id, 'connected' => $connected]);
				foreach ($building['building'] as &$b)
					if ($b['id'] == $building_id) $b['selected']= '1';
				$result= $api->exec('cat_address.street.get', ['id' => $street_id, 'connected' => $connected])['street'];
				if ($result) $city_id= $result['city_id'];
			}
			if ($city_id)
			{
				$street= $api->exec('cat_address.street.get', ['city_id' => $city_id, 'connected' => $connected]);
				foreach ($street['street'] as &$s)
					if ($s['id'] == $street_id) $s['selected']= '1';
			}
			$city= $api->exec('cat_address.city.get', ['connected' => $connected]);
			foreach ($city['city'] as &$c)
				if ($c['id'] == $city_id) $c['selected']= '1';
			//
			return ['data' => array_merge($city, $street, $building, $address)];
		}
		else
		{
			if ($building_id != '' && $mountpoint)
			{
				return ['data' => $api->exec('cat_address.address.get', ['building_id' => $building_id, 'mountpoint' => $mountpoint, 'shortname' => $mountpoint])];
			}
			else if ($street_id != '')
			{
				return ['data' => $api->exec('cat_address.building.get', ['street_id' => $street_id, 'connected' => $connected])];
			}
			else if ($city_id != '')
			{
				return ['data' => $api->exec('cat_address.street.get', ['city_id' => $city_id, 'connected' => $connected])];
			}
			//
			return ['data' => $api->exec('cat_address.city.get', ['connected' => $connected])];
		}
	}

	//
	static function API_get($api)
	{
		return ['data' => $api->exec('cat_address.address.get', $_POST['address'])];
	}

}}

?>
