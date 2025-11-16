import { useEffect, useState } from 'react';
import { Card, CardContent } from '../components/ui/Card';
import Icon from '../components/ui/Icon';
import api from '../services/api';
import MwendoLogo from '../components/MwendoLogo';

interface Stats {
  total_users: number;
  total_drivers: number;
  total_rides: number;
  completed_rides: number;
  total_revenue: number;
  pending_drivers: number;
}

interface StatCardProps {
  title: string;
  value: string | number;
  icon: string;
  color: string;
  change?: string;
}

function StatCard({ title, value, icon, color, change }: StatCardProps) {
  return (
    <Card className="glass-card hover:shadow-lg transition-all duration-300 hover:scale-105">
      <CardContent className="p-6">
        <div className="flex justify-between items-start">
          <div>
            <p className="text-sm font-medium text-gray-600 mb-1">{title}</p>
            <h3 className="text-3xl font-bold text-gray-900 mb-1">
              {typeof value === 'number' ? value.toLocaleString('fr-FR') : value}
            </h3>
            {change && (
              <p className="text-xs text-green-600 font-medium">{change}</p>
            )}
          </div>
          <div
            className="w-14 h-14 rounded-lg flex items-center justify-center"
            style={{ backgroundColor: `${color}15`, color: color }}
          >
            <Icon name={icon} size="lg" />
          </div>
        </div>
      </CardContent>
    </Card>
  );
}

export default function Dashboard() {
  const [stats, setStats] = useState<Stats | null>(null);
  const [loading, setLoading] = useState(true);

  useEffect(() => {
    const fetchStats = async () => {
      try {
        const response = await api.get('/admin/stats');
        setStats(response.data);
      } catch (error) {
        console.error('Error fetching stats:', error);
      } finally {
        setLoading(false);
      }
    };
    fetchStats();
  }, []);

  if (loading) {
    return (
      <div className="flex justify-center items-center min-h-[400px] flex-col gap-4">
        <div className="animate-spin rounded-full h-12 w-12 border-b-2 border-primary"></div>
        <p className="text-gray-600">Chargement des statistiques...</p>
      </div>
    );
  }

  const formatCurrency = (amount: number) => {
    return new Intl.NumberFormat('fr-FR', {
      style: 'decimal',
      minimumFractionDigits: 0,
      maximumFractionDigits: 0,
    }).format(amount) + ' XOF';
  };

  const statCards = [
    {
      title: 'Utilisateurs totaux',
      value: stats?.total_users || 0,
      icon: 'users',
      color: 'hsl(221, 83%, 53%)',
      change: 'Tous les utilisateurs',
    },
    {
      title: 'Conducteurs actifs',
      value: stats?.total_drivers || 0,
      icon: 'user',
      color: 'hsl(142, 76%, 36%)',
      change: `${stats?.pending_drivers || 0} en attente`,
    },
    {
      title: 'Courses totales',
      value: stats?.total_rides || 0,
      icon: 'car',
      color: 'hsl(154, 30%, 28%)',
      change: `${stats?.completed_rides || 0} terminées`,
    },
    {
      title: 'Revenus totaux',
      value: formatCurrency(stats?.total_revenue || 0),
      icon: 'dollar-sign',
      color: 'hsl(25, 95%, 53%)',
      change: 'Toutes les transactions',
    },
    {
      title: 'Courses terminées',
      value: stats?.completed_rides || 0,
      icon: 'trending-up',
      color: 'hsl(142, 76%, 36%)',
      change: `${stats?.total_rides ? Math.round((stats.completed_rides / stats.total_rides) * 100) : 0}% du total`,
    },
    {
      title: 'Conducteurs en attente',
      value: stats?.pending_drivers || 0,
      icon: 'clock',
      color: 'hsl(25, 95%, 53%)',
      change: 'Validation requise',
    },
  ];

  return (
    <div className="p-6">
      <div className="mb-6">
        <div className="flex items-center gap-4 mb-2">
          <MwendoLogo width={120} height={48} className="text-primary" />
          <h1 className="text-3xl font-bold text-primary">
            Tableau de bord CityMoov
          </h1>
        </div>
        <p className="text-gray-600">
          Vue d'ensemble de votre plateforme de transport
        </p>
      </div>

      <div className="grid grid-cols-1 sm:grid-cols-2 md:grid-cols-3 gap-6">
        {statCards.map((card, index) => (
          <StatCard key={index} {...card} />
        ))}
      </div>

      <div className="grid grid-cols-1 md:grid-cols-2 gap-6 mt-6">
        <Card className="glass-card">
          <CardContent className="p-6">
            <h3 className="text-lg font-semibold mb-4">Activités récentes</h3>
            <div className="flex flex-col gap-4">
              <div className="flex items-center gap-3">
                <div className="w-10 h-10 rounded-full bg-primary flex items-center justify-center text-white">
                  <Icon name="car" size="sm" />
                </div>
                <div className="flex-1">
                  <p className="text-sm font-semibold">Nouvelle course créée</p>
                  <p className="text-xs text-gray-500">Il y a 5 minutes</p>
                </div>
              </div>
              <div className="flex items-center gap-3">
                <div className="w-10 h-10 rounded-full bg-green-600 flex items-center justify-center text-white">
                  <Icon name="user" size="sm" />
                </div>
                <div className="flex-1">
                  <p className="text-sm font-semibold">Nouveau conducteur approuvé</p>
                  <p className="text-xs text-gray-500">Il y a 15 minutes</p>
                </div>
              </div>
              <div className="flex items-center gap-3">
                <div className="w-10 h-10 rounded-full bg-blue-600 flex items-center justify-center text-white">
                  <Icon name="dollar-sign" size="sm" />
                </div>
                <div className="flex-1">
                  <p className="text-sm font-semibold">Paiement complété</p>
                  <p className="text-xs text-gray-500">Il y a 30 minutes</p>
                </div>
              </div>
            </div>
          </CardContent>
        </Card>
        <Card className="glass-card">
          <CardContent className="p-6">
            <h3 className="text-lg font-semibold mb-4">Statistiques rapides</h3>
            <div className="flex flex-col gap-4">
              <div className="flex justify-between">
                <p className="text-sm text-gray-600">Taux de complétion</p>
                <p className="text-sm font-semibold">
                  {stats?.total_rides
                    ? Math.round((stats.completed_rides / stats.total_rides) * 100)
                    : 0}%
                </p>
              </div>
              <div className="flex justify-between">
                <p className="text-sm text-gray-600">Revenu moyen par course</p>
                <p className="text-sm font-semibold">
                  {stats?.completed_rides && stats?.total_revenue
                    ? formatCurrency(Math.round(stats.total_revenue / stats.completed_rides))
                    : '0 XOF'}
                </p>
              </div>
              <div className="flex justify-between">
                <p className="text-sm text-gray-600">Conducteurs actifs</p>
                <p className="text-sm font-semibold">
                  {stats?.total_drivers ? stats.total_drivers - (stats.pending_drivers || 0) : 0}
                </p>
              </div>
            </div>
          </CardContent>
        </Card>
      </div>
    </div>
  );
}
