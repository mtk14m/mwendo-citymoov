import { useState, useEffect } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '../components/ui/Card';
import { Input } from '../components/ui/Input';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '../components/ui/Select';
import { Button } from '../components/ui/Button';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '../components/ui/Table';
import StatusBadge from '../components/ui/StatusBadge';
import Icon from '../components/ui/Icon';
import api from '../services/api';

interface Ride {
  id: number;
  rider_id: number;
  driver_id?: number;
  start_address: string;
  end_address?: string;
  status: 'pending' | 'accepted' | 'in_progress' | 'completed' | 'cancelled';
  price?: number;
  payment_method?: 'cash' | 'mobile_money' | 'card';
  vehicle_type: 'standard' | 'premium' | 'xl';
  created_at: string;
  updated_at: string;
}

export default function Rides() {
  const [rides, setRides] = useState<Ride[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [statusFilter, setStatusFilter] = useState('all');

  useEffect(() => {
    loadRides();
  }, []);

  const loadRides = async () => {
    try {
      setLoading(true);
      const response = await api.get('/admin/rides');
      setRides(response.data);
    } catch (error) {
      console.error('Error loading rides:', error);
    } finally {
      setLoading(false);
    }
  };

  const formatCurrency = (amount?: number) => {
    if (!amount) return 'N/A';
    return new Intl.NumberFormat('fr-FR', {
      style: 'decimal',
      minimumFractionDigits: 0,
      maximumFractionDigits: 0,
    }).format(amount) + ' XOF';
  };

  const filteredRides = rides.filter((ride) => {
    const matchesSearch =
      ride.start_address.toLowerCase().includes(searchTerm.toLowerCase()) ||
      ride.end_address?.toLowerCase().includes(searchTerm.toLowerCase());
    const matchesStatus = statusFilter === 'all' || ride.status === statusFilter;
    return matchesSearch && matchesStatus;
  });

  const getStatusBadgeStatus = (status: string): 'success' | 'warning' | 'error' | 'info' | 'pending' | 'completed' | 'in_progress' | 'accepted' | 'cancelled' => {
    switch (status) {
      case 'completed':
        return 'completed';
      case 'in_progress':
        return 'in_progress';
      case 'accepted':
        return 'accepted';
      case 'pending':
        return 'pending';
      case 'cancelled':
        return 'cancelled';
      default:
        return 'pending';
    }
  };

  const getStatusLabel = (status: string) => {
    switch (status) {
      case 'completed':
        return 'Terminée';
      case 'in_progress':
        return 'En cours';
      case 'accepted':
        return 'Acceptée';
      case 'pending':
        return 'En attente';
      case 'cancelled':
        return 'Annulée';
      default:
        return status;
    }
  };

  const getPaymentMethodLabel = (method?: string) => {
    switch (method) {
      case 'cash':
        return 'Espèces';
      case 'mobile_money':
        return 'Mobile Money';
      case 'card':
        return 'Carte';
      default:
        return 'N/A';
    }
  };

  const stats = {
    total: rides.length,
    completed: rides.filter((r) => r.status === 'completed').length,
    inProgress: rides.filter((r) => r.status === 'in_progress').length,
    cancelled: rides.filter((r) => r.status === 'cancelled').length,
    revenue: rides
      .filter((r) => r.status === 'completed' && r.price)
      .reduce((sum, r) => sum + (r.price || 0), 0),
  };

  if (loading) {
    return (
      <div className="flex justify-center items-center min-h-[400px]">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
      </div>
    );
  }

  return (
    <div className="p-6">
      <div className="mb-6">
        <h1 className="text-3xl font-bold text-primary mb-2">
          Gestion des courses
        </h1>
        <p className="text-gray-600">
          Suivez et gérez toutes les courses de la plateforme
        </p>
      </div>

      {/* Stats Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-5 gap-4 mb-6">
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold">{stats.total}</div>
            <div className="text-sm text-gray-600 mt-1">Total courses</div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold text-green-600">{stats.completed}</div>
            <div className="text-sm text-gray-600 mt-1">Terminées</div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold text-blue-600">{stats.inProgress}</div>
            <div className="text-sm text-gray-600 mt-1">En cours</div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold text-red-600">{stats.cancelled}</div>
            <div className="text-sm text-gray-600 mt-1">Annulées</div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold text-green-600">{formatCurrency(stats.revenue)}</div>
            <div className="text-sm text-gray-600 mt-1">Revenus</div>
          </CardContent>
        </Card>
      </div>

      <Card className="glass-card">
        <CardHeader>
          <CardTitle>Liste des courses</CardTitle>
          <p className="text-sm text-gray-600 mt-1">Suivez toutes les courses en temps réel</p>
        </CardHeader>
        <CardContent>
          {/* Filters */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-6">
            <Input
              placeholder="Rechercher une course..."
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
            <Select value={statusFilter} onValueChange={setStatusFilter}>
              <SelectTrigger>
                <SelectValue placeholder="Filtrer par statut" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="all">Tous les statuts</SelectItem>
                <SelectItem value="pending">En attente</SelectItem>
                <SelectItem value="accepted">Acceptée</SelectItem>
                <SelectItem value="in_progress">En cours</SelectItem>
                <SelectItem value="completed">Terminée</SelectItem>
                <SelectItem value="cancelled">Annulée</SelectItem>
              </SelectContent>
            </Select>
          </div>

          {/* Table */}
          <div className="border rounded-lg overflow-hidden">
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>ID</TableHead>
                  <TableHead>Départ</TableHead>
                  <TableHead>Destination</TableHead>
                  <TableHead>Prix</TableHead>
                  <TableHead>Paiement</TableHead>
                  <TableHead>Statut</TableHead>
                  <TableHead>Date</TableHead>
                  <TableHead className="text-right">Actions</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {filteredRides.length === 0 ? (
                  <TableRow>
                    <TableCell colSpan={8} className="text-center py-8">
                      <p className="text-gray-500">Aucune course trouvée</p>
                    </TableCell>
                  </TableRow>
                ) : (
                  filteredRides.map((ride) => (
                    <TableRow key={ride.id}>
                      <TableCell>#{ride.id}</TableCell>
                      <TableCell>{ride.start_address}</TableCell>
                      <TableCell>{ride.end_address || 'N/A'}</TableCell>
                      <TableCell>{formatCurrency(ride.price)}</TableCell>
                      <TableCell>{getPaymentMethodLabel(ride.payment_method)}</TableCell>
                      <TableCell>
                        <StatusBadge
                          status={getStatusBadgeStatus(ride.status)}
                          size="sm"
                        >
                          {getStatusLabel(ride.status)}
                        </StatusBadge>
                      </TableCell>
                      <TableCell>
                        {new Date(ride.created_at).toLocaleDateString('fr-FR', {
                          day: '2-digit',
                          month: '2-digit',
                          year: 'numeric',
                          hour: '2-digit',
                          minute: '2-digit',
                        })}
                      </TableCell>
                      <TableCell className="text-right">
                        <Button variant="ghost" size="icon">
                          <Icon name="eye" size="sm" />
                        </Button>
                      </TableCell>
                    </TableRow>
                  ))
                )}
              </TableBody>
            </Table>
          </div>
        </CardContent>
      </Card>
    </div>
  );
}
