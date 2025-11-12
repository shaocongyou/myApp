import React, { Suspense } from 'react';
import { translate } from 'react-jhipster';
import { importRemote } from '@module-federation/utilities';
import { NavDropdown } from './menu-components';

const EntitiesMenuItems = React.lazy(() => import('app/entities/menu').catch(() => import('app/shared/error/error-loading')));

const MyAdminEntitiesMenuItems = React.lazy(async () =>
  importRemote<any>({
    url: `./services/myadmin`,
    scope: 'myadmin',
    module: './entities-menu',
  }).catch(() => import('app/shared/error/error-loading')),
);

const MyPortalEntitiesMenuItems = React.lazy(async () =>
  importRemote<any>({
    url: `./services/myportal`,
    scope: 'myportal',
    module: './entities-menu',
  }).catch(() => import('app/shared/error/error-loading')),
);

export const EntitiesMenu = () => (
  <NavDropdown
    icon="th-list"
    name={translate('global.menu.entities.main')}
    id="entity-menu"
    data-cy="entity"
    style={{ maxHeight: '80vh', overflow: 'auto' }}
  >
    <Suspense fallback={<div>loading...</div>}>
      <EntitiesMenuItems />
    </Suspense>
    <Suspense fallback={<div>loading...</div>}>
      <MyAdminEntitiesMenuItems />
    </Suspense>
    <Suspense fallback={<div>loading...</div>}>
      <MyPortalEntitiesMenuItems />
    </Suspense>
  </NavDropdown>
);
