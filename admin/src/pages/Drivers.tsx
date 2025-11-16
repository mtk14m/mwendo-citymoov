import { useState, useEffect } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '../components/ui/Card';
import { Input } from '../components/ui/Input';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '../components/ui/Select';
import { Button } from '../components/ui/Button';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '../components/ui/Table';
import StatusBadge from '../components/ui/StatusBadge';
import ConfirmDialog from '../components/ui/ConfirmDialog';
import Icon from '../components/ui/Icon';
import api from '../services/api';

interface Driver {
  id: number;
  phone: string;
  email?: string;
  first_name?: string;
  last_name?: string;
  status: 'pending' | 'active' | 'banned';
  license_number?: string;
  vehicle_make?: string;
  vehicle_model?: string;
  vehicle_plate?: string;
  rating: number;
  total_rides: number;
  created_at: string;
}

export default function Drivers() {
  const [drivers, setDrivers] = useState<Driver[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [statusFilter, setStatusFilter] = useState('all');
  const [isApproveDialogOpen, setIsApproveDialogOpen] = useState(false);
  const [isRejectDialogOpen, setIsRejectDialogOpen] = useState(false);
  const [selectedDriver, setSelectedDriver] = useState<Driver | null>(null);

  useEffect(() => {
    loadDrivers();
  }, []);

  const loadDrivers = async () => {
    try {
      setLoading(true);
      const allResponse = await api.get('/admin/users');
      const allDrivers = allResponse.data.filter((u: any) => u.role === 'driver');
      setDrivers(allDrivers);
    } catch (error) {
      console.error('Error loading drivers:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleApprove = (driver: Driver) => {
    setSelectedDriver(driver);
    setIsApproveDialogOpen(true);
  };

  const handleReject = (driver: Driver) => {
    setSelectedDriver(driver);
    setIsRejectDialogOpen(true);
  };

  const confirmApprove = async () => {
    if (!selectedDriver) return;
    try {
      await api.patch(`/admin/drivers/${selectedDriver.id}/approve`);
      await loadDrivers();
      setIsApproveDialogOpen(false);
      setSelectedDriver(null);
    } catch (error) {
      console.error('Error approving driver:', error);
    }
  };

  const confirmReject = async () => {
    if (!selectedDriver) return;
    try {
      await api.patch(`/admin/drivers/${selectedDriver.id}/reject`);
      await loadDrivers();
      setIsRejectDialogOpen(false);
      setSelectedDriver(null);
    } catch (error) {
      console.error('Error rejecting driver:', error);
    }
  };

  const filteredDrivers = drivers.filter((driver) => {
    const matchesSearch =
      driver.phone.toLowerCase().includes(searchTerm.toLowerCase()) ||
      driver.email?.toLowerCase().includes(searchTerm.toLowerCase()) ||
      driver.first_name?.toLowerCase().includes(searchTerm.toLowerCase()) ||
      driver.last_name?.toLowerCase().includes(searchTerm.toLowerCase()) ||
      driver.vehicle_plate?.toLowerCase().includes(searchTerm.toLowerCase());
    const matchesStatus = statusFilter === 'all' || driver.status === statusFilter;
    return matchesSearch && matchesStatus;
  });

  const pendingCount = drivers.filter((d) => d.status === 'pending').length;
  const activeCount = drivers.filter((d) => d.status === 'active').length;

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
          Gestion des conducteurs
        </h1>
        <p className="text-gray-600">
          Validez et gérez les conducteurs de la plateforme
        </p>
      </div>

      {/* Stats Cards */}
      <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-4 gap-4 mb-6">
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold">{drivers.length}</div>
            <div className="text-sm text-gray-600 mt-1">Total conducteurs</div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold text-yellow-600">{pendingCount}</div>
            <div className="text-sm text-gray-600 mt-1">En attente</div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold text-green-600">{activeCount}</div>
            <div className="text-sm text-gray-600 mt-1">Actifs</div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-4">
            <div className="text-3xl font-bold">
              {drivers.length > 0
                ? (drivers.reduce((sum, d) => sum + d.rating, 0) / drivers.length).toFixed(1)
                : '0.0'}
            </div>
            <div className="text-sm text-gray-600 mt-1">Note moyenne</div>
          </CardContent>
        </Card>
      </div>

      <Card className="glass-card">
        <CardHeader>
          <CardTitle>Liste des conducteurs</CardTitle>
          <p className="text-sm text-gray-600 mt-1">Validez et gérez les demandes d'inscription</p>
        </CardHeader>
        <CardContent>
          {/* Filters */}
          <div className="grid grid-cols-1 md:grid-cols-2 gap-4 mb-6">
            <Input
              placeholder="Rechercher un conducteur..."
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
                <SelectItem value="active">Actif</SelectItem>
                <SelectItem value="banned">Banni</SelectItem>
              </SelectContent>
            </Select>
          </div>

          {/* Table */}
          <div className="border rounded-lg overflow-hidden">
            <Table>
              <TableHeader>
                <TableRow>
                  <TableHead>Nom</TableHead>
                  <TableHead>Téléphone</TableHead>
                  <TableHead>Véhicule</TableHead>
                  <TableHead>Plaque</TableHead>
                  <TableHead>Note</TableHead>
                  <TableHead>Courses</TableHead>
                  <TableHead>Statut</TableHead>
                  <TableHead className="text-right">Actions</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {filteredDrivers.length === 0 ? (
                  <TableRow>
                    <TableCell colSpan={8} className="text-center py-8">
                      <p className="text-gray-500">Aucun conducteur trouvé</p>
                    </TableCell>
                  </TableRow>
                ) : (
                  filteredDrivers.map((driver) => (
                    <TableRow key={driver.id}>
                      <TableCell>
                        {driver.first_name || driver.last_name
                          ? `${driver.first_name || ''} ${driver.last_name || ''}`.trim()
                          : 'N/A'}
                      </TableCell>
                      <TableCell>{driver.phone}</TableCell>
                      <TableCell>
                        {driver.vehicle_make && driver.vehicle_model
                          ? `${driver.vehicle_make} ${driver.vehicle_model}`
                          : 'N/A'}
                      </TableCell>
                      <TableCell>{driver.vehicle_plate || 'N/A'}</TableCell>
                      <TableCell>
                        <StatusBadge
                          status={driver.rating >= 4 ? 'success' : driver.rating >= 3 ? 'warning' : 'error'}
                          size="sm"
                        >
                          {driver.rating.toFixed(1)}
                        </StatusBadge>
                      </TableCell>
                      <TableCell>{driver.total_rides}</TableCell>
                      <TableCell>
                        <StatusBadge
                          status={driver.status === 'active' ? 'active' : driver.status === 'pending' ? 'pending' : 'banned'}
                          size="sm"
                        >
                          {driver.status === 'active'
                            ? 'Actif'
                            : driver.status === 'pending'
                            ? 'En attente'
                            : 'Banni'}
                        </StatusBadge>
                      </TableCell>
                      <TableCell className="text-right">
                        <div className="flex items-center justify-end gap-2">
                          {driver.status === 'pending' && (
                            <>
                              <Button
                                size="sm"
                                variant="default"
                                className="bg-green-600 hover:bg-green-700"
                                onClick={() => handleApprove(driver)}
                              >
                                <Icon name="check-circle" size="sm" className="mr-1" />
                                Approuver
                              </Button>
                              <Button
                                size="sm"
                                variant="outline"
                                className="border-red-600 text-red-600 hover:bg-red-50"
                                onClick={() => handleReject(driver)}
                              >
                                <Icon name="x-circle" size="sm" className="mr-1" />
                                Rejeter
                              </Button>
                            </>
                          )}
                          <Button variant="ghost" size="icon">
                            <Icon name="eye" size="sm" />
                          </Button>
                        </div>
                      </TableCell>
                    </TableRow>
                  ))
                )}
              </TableBody>
            </Table>
          </div>
        </CardContent>
      </Card>

      <ConfirmDialog
        isOpen={isApproveDialogOpen}
        onClose={() => setIsApproveDialogOpen(false)}
        onConfirm={confirmApprove}
        title="Approuver le conducteur"
        message={`Êtes-vous sûr de vouloir approuver ${selectedDriver?.first_name || selectedDriver?.phone} ?`}
        confirmText="Approuver"
        variant="info"
      />

      <ConfirmDialog
        isOpen={isRejectDialogOpen}
        onClose={() => setIsRejectDialogOpen(false)}
        onConfirm={confirmReject}
        title="Rejeter le conducteur"
        message={`Êtes-vous sûr de vouloir rejeter ${selectedDriver?.first_name || selectedDriver?.phone} ?`}
        confirmText="Rejeter"
        variant="warning"
      />
    </div>
  );
}
