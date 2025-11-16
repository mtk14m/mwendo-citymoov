import { useState, useEffect } from 'react';
import { Card, CardContent, CardHeader, CardTitle } from '../components/ui/Card';
import { Input } from '../components/ui/Input';
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '../components/ui/Select';
import { Button } from '../components/ui/Button';
import { Table, TableBody, TableCell, TableHead, TableHeader, TableRow } from '../components/ui/Table';
import StatusBadge from '../components/ui/StatusBadge';
import ConfirmDialog from '../components/ui/ConfirmDialog';
import { DropdownMenu, DropdownMenuItem } from '../components/ui/DropdownMenu';
import Icon from '../components/ui/Icon';
import api from '../services/api';

interface User {
  id: number;
  phone: string;
  email?: string;
  first_name?: string;
  last_name?: string;
  role: 'rider' | 'driver' | 'admin';
  status: 'pending' | 'active' | 'banned';
  phone_verified: boolean;
  created_at: string;
}

export default function Users() {
  const [users, setUsers] = useState<User[]>([]);
  const [loading, setLoading] = useState(true);
  const [searchTerm, setSearchTerm] = useState('');
  const [roleFilter, setRoleFilter] = useState('all');
  const [statusFilter, setStatusFilter] = useState('all');
  const [selectedUser, setSelectedUser] = useState<User | null>(null);
  const [isDeleteDialogOpen, setIsDeleteDialogOpen] = useState(false);
  const [isStatusDialogOpen, setIsStatusDialogOpen] = useState(false);
  const [newStatus, setNewStatus] = useState<'active' | 'banned'>('active');

  useEffect(() => {
    loadUsers();
  }, []);

  const loadUsers = async () => {
    try {
      setLoading(true);
      const response = await api.get('/admin/users');
      setUsers(response.data);
    } catch (error) {
      console.error('Error loading users:', error);
    } finally {
      setLoading(false);
    }
  };

  const handleDelete = () => {
    if (selectedUser) {
      setIsDeleteDialogOpen(true);
    }
  };

  const handleStatusChange = (status: 'active' | 'banned') => {
    if (selectedUser) {
      setNewStatus(status);
      setIsStatusDialogOpen(true);
    }
  };

  const confirmDelete = async () => {
    if (!selectedUser) return;
    try {
      await api.patch(`/admin/users/${selectedUser.id}/status`, { status: 'banned' });
      await loadUsers();
      setIsDeleteDialogOpen(false);
      setSelectedUser(null);
    } catch (error) {
      console.error('Error deleting user:', error);
    }
  };

  const confirmStatusChange = async () => {
    if (!selectedUser) return;
    try {
      await api.patch(`/admin/users/${selectedUser.id}/status`, { status: newStatus });
      await loadUsers();
      setIsStatusDialogOpen(false);
      setSelectedUser(null);
    } catch (error) {
      console.error('Error updating status:', error);
    }
  };

  const filteredUsers = users.filter((user) => {
    const matchesSearch =
      user.phone.toLowerCase().includes(searchTerm.toLowerCase()) ||
      user.email?.toLowerCase().includes(searchTerm.toLowerCase()) ||
      user.first_name?.toLowerCase().includes(searchTerm.toLowerCase()) ||
      user.last_name?.toLowerCase().includes(searchTerm.toLowerCase());
    const matchesRole = roleFilter === 'all' || user.role === roleFilter;
    const matchesStatus = statusFilter === 'all' || user.status === statusFilter;
    return matchesSearch && matchesRole && matchesStatus;
  });

  const getStatusBadgeStatus = (status: string): 'success' | 'warning' | 'error' | 'pending' | 'active' | 'banned' => {
    switch (status) {
      case 'active':
        return 'active';
      case 'pending':
        return 'pending';
      case 'banned':
        return 'banned';
      default:
        return 'pending';
    }
  };

  const getStatusLabel = (status: string) => {
    switch (status) {
      case 'active':
        return 'Actif';
      case 'pending':
        return 'En attente';
      case 'banned':
        return 'Banni';
      default:
        return status;
    }
  };

  const getRoleLabel = (role: string) => {
    switch (role) {
      case 'rider':
        return 'Passager';
      case 'driver':
        return 'Conducteur';
      case 'admin':
        return 'Administrateur';
      default:
        return role;
    }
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
          Gestion des utilisateurs
        </h1>
        <p className="text-gray-600">
          Gérez tous les utilisateurs de la plateforme
        </p>
      </div>

      <Card className="glass-card">
        <CardHeader>
          <CardTitle>Liste des utilisateurs</CardTitle>
          <p className="text-sm text-gray-600 mt-1">Recherchez et gérez les utilisateurs</p>
        </CardHeader>
        <CardContent>
          {/* Filters */}
          <div className="grid grid-cols-1 md:grid-cols-3 gap-4 mb-6">
            <Input
              placeholder="Rechercher par nom, email, téléphone..."
              value={searchTerm}
              onChange={(e) => setSearchTerm(e.target.value)}
            />
            <Select value={roleFilter} onValueChange={setRoleFilter}>
              <SelectTrigger>
                <SelectValue placeholder="Filtrer par rôle" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="all">Tous les rôles</SelectItem>
                <SelectItem value="rider">Passager</SelectItem>
                <SelectItem value="driver">Conducteur</SelectItem>
                <SelectItem value="admin">Administrateur</SelectItem>
              </SelectContent>
            </Select>
            <Select value={statusFilter} onValueChange={setStatusFilter}>
              <SelectTrigger>
                <SelectValue placeholder="Filtrer par statut" />
              </SelectTrigger>
              <SelectContent>
                <SelectItem value="all">Tous les statuts</SelectItem>
                <SelectItem value="active">Actif</SelectItem>
                <SelectItem value="pending">En attente</SelectItem>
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
                  <TableHead>Email</TableHead>
                  <TableHead>Rôle</TableHead>
                  <TableHead>Statut</TableHead>
                  <TableHead>Vérifié</TableHead>
                  <TableHead>Date d'inscription</TableHead>
                  <TableHead className="text-right">Actions</TableHead>
                </TableRow>
              </TableHeader>
              <TableBody>
                {filteredUsers.length === 0 ? (
                  <TableRow>
                    <TableCell colSpan={8} className="text-center py-8">
                      <p className="text-gray-500">Aucun utilisateur trouvé</p>
                    </TableCell>
                  </TableRow>
                ) : (
                  filteredUsers.map((user) => (
                    <TableRow key={user.id}>
                      <TableCell>
                        {user.first_name || user.last_name
                          ? `${user.first_name || ''} ${user.last_name || ''}`.trim()
                          : 'N/A'}
                      </TableCell>
                      <TableCell>{user.phone}</TableCell>
                      <TableCell>{user.email || 'N/A'}</TableCell>
                      <TableCell>
                        <StatusBadge
                          status={user.role === 'admin' ? 'info' : 'pending'}
                          size="sm"
                        >
                          {getRoleLabel(user.role)}
                        </StatusBadge>
                      </TableCell>
                      <TableCell>
                        <StatusBadge
                          status={getStatusBadgeStatus(user.status)}
                          size="sm"
                        >
                          {getStatusLabel(user.status)}
                        </StatusBadge>
                      </TableCell>
                      <TableCell>
                        <StatusBadge
                          status={user.phone_verified ? 'success' : 'pending'}
                          size="sm"
                        >
                          {user.phone_verified ? 'Oui' : 'Non'}
                        </StatusBadge>
                      </TableCell>
                      <TableCell>
                        {new Date(user.created_at).toLocaleDateString('fr-FR')}
                      </TableCell>
                      <TableCell className="text-right">
                        <DropdownMenu
                          trigger={
                            <Button variant="ghost" size="icon">
                              <Icon name="more-vert" size="sm" />
                            </Button>
                          }
                        >
                          <DropdownMenuItem
                            icon="eye"
                            onClick={() => {
                              setSelectedUser(null);
                            }}
                          >
                            Voir détails
                          </DropdownMenuItem>
                          {user.status === 'active' && (
                            <DropdownMenuItem
                              icon="x-circle"
                              className="text-red-600"
                              onClick={() => {
                                setSelectedUser(user);
                                handleStatusChange('banned');
                              }}
                            >
                              Bannir
                            </DropdownMenuItem>
                          )}
                          {user.status === 'banned' && (
                            <DropdownMenuItem
                              icon="check-circle"
                              className="text-green-600"
                              onClick={() => {
                                setSelectedUser(user);
                                handleStatusChange('active');
                              }}
                            >
                              Activer
                            </DropdownMenuItem>
                          )}
                          <DropdownMenuItem
                            icon="trash"
                            className="text-red-600"
                            onClick={() => {
                              setSelectedUser(user);
                              handleDelete();
                            }}
                          >
                            Supprimer
                          </DropdownMenuItem>
                        </DropdownMenu>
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
        isOpen={isDeleteDialogOpen}
        onClose={() => setIsDeleteDialogOpen(false)}
        onConfirm={confirmDelete}
        title="Supprimer l'utilisateur"
        message={`Êtes-vous sûr de vouloir supprimer l'utilisateur ${selectedUser?.phone} ? Cette action est irréversible.`}
        confirmText="Supprimer"
        variant="danger"
      />

      <ConfirmDialog
        isOpen={isStatusDialogOpen}
        onClose={() => setIsStatusDialogOpen(false)}
        onConfirm={confirmStatusChange}
        title={`${newStatus === 'active' ? 'Activer' : 'Bannir'} l'utilisateur`}
        message={`Êtes-vous sûr de vouloir ${newStatus === 'active' ? 'activer' : 'bannir'} cet utilisateur ?`}
        confirmText="Confirmer"
        variant={newStatus === 'banned' ? 'warning' : 'info'}
      />
    </div>
  );
}
