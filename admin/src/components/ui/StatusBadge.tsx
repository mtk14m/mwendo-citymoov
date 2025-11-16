import React from 'react';
import Icon from './Icon';
import { cn } from '../../lib/cn';

interface StatusBadgeProps {
  status: 'success' | 'warning' | 'error' | 'info' | 'pending' | 'active' | 'banned' | 'completed' | 'in_progress' | 'accepted' | 'cancelled' | 'failed' | 'refunded';
  children: React.ReactNode;
  className?: string;
  showIcon?: boolean;
  size?: 'sm' | 'md' | 'lg';
}

const StatusBadge: React.FC<StatusBadgeProps> = ({
  status,
  children,
  className = '',
  showIcon = false,
  size = 'sm'
}) => {
  const statusConfig: Record<string, { classes: string; icon?: string; iconColor?: string }> = {
    success: {
      classes: 'bg-green-50 text-green-700 border border-green-200',
      icon: 'check-circle',
      iconColor: 'text-green-600'
    },
    warning: {
      classes: 'bg-yellow-50 text-yellow-700 border border-yellow-200',
      icon: 'clock',
      iconColor: 'text-yellow-600'
    },
    error: {
      classes: 'bg-red-50 text-red-700 border border-red-200',
      icon: 'x-circle',
      iconColor: 'text-red-600'
    },
    info: {
      classes: 'bg-blue-50 text-blue-700 border border-blue-200',
      icon: 'info',
      iconColor: 'text-blue-600'
    },
    pending: {
      classes: 'bg-slate-100 text-slate-700 border border-slate-200',
      icon: 'clock',
      iconColor: 'text-slate-600'
    },
    active: {
      classes: 'bg-green-50 text-green-700 border border-green-200',
      icon: 'check-circle',
      iconColor: 'text-green-600'
    },
    banned: {
      classes: 'bg-red-50 text-red-700 border border-red-200',
      icon: 'x-circle',
      iconColor: 'text-red-600'
    },
    completed: {
      classes: 'bg-green-50 text-green-700 border border-green-200',
      icon: 'check-circle',
      iconColor: 'text-green-600'
    },
    in_progress: {
      classes: 'bg-blue-50 text-blue-700 border border-blue-200',
      icon: 'clock',
      iconColor: 'text-blue-600'
    },
    accepted: {
      classes: 'bg-primary/10 text-primary border border-primary/20',
      icon: 'check-circle',
      iconColor: 'text-primary'
    },
    cancelled: {
      classes: 'bg-red-50 text-red-700 border border-red-200',
      icon: 'x-circle',
      iconColor: 'text-red-600'
    },
    failed: {
      classes: 'bg-red-50 text-red-700 border border-red-200',
      icon: 'x-circle',
      iconColor: 'text-red-600'
    },
    refunded: {
      classes: 'bg-blue-50 text-blue-700 border border-blue-200',
      icon: 'info',
      iconColor: 'text-blue-600'
    }
  };

  const sizeClasses = {
    sm: 'px-2 py-0.5 text-xs',
    md: 'px-3 py-1 text-sm',
    lg: 'px-4 py-1.5 text-base'
  };

  const iconSizes = {
    sm: 'sm' as const,
    md: 'sm' as const,
    lg: 'md' as const
  };

  const config = statusConfig[status] || statusConfig.pending;

  return (
    <span
      className={cn(
        'inline-flex items-center gap-1.5 rounded-full font-medium',
        config.classes,
        sizeClasses[size],
        className
      )}
    >
      {showIcon && config.icon && (
        <Icon
          name={config.icon as any}
          size={iconSizes[size]}
          className={config.iconColor}
        />
      )}
      {children}
    </span>
  );
};

export default StatusBadge;

