<?php
namespace App\Models;
use CodeIgniter\Model;
class TransitModel extends Model {
 protected $table='bookings'; protected $primaryKey='id'; protected $allowedFields=['code','user_id','schedule_id','passenger','identity_no','total','status','sender','bank','account','proof'];
 public function schedules(){return $this->db->table('schedules s')->select('s.*,b.name,b.capacity,r.origin,r.destination')->join('buses b','b.id=s.bus_id')->join('routes r','r.id=s.route_id');}
 public function details(){return $this->db->table('bookings k')->select('k.*,s.departure,b.name,r.origin,r.destination,u.email')->join('schedules s','s.id=k.schedule_id')->join('buses b','b.id=s.bus_id')->join('routes r','r.id=s.route_id')->join('users u','u.id=k.user_id');}
}
