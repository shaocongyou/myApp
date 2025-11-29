import React from 'react';
import { Translate } from 'react-jhipster'; // eslint-disable-line

import MenuItem from 'app/shared/layout/menus/menu-item'; // eslint-disable-line

const FitnessMenu = React.lazy(() => import('fitness/entities-menu'));

const EntitiesMenu = () => {
  return (
    <>
      {/* prettier-ignore */}
      <React.Suspense fallback={<>Loading...</>}>
        <FitnessMenu />
      </React.Suspense>
      {/* jhipster-needle-add-entity-to-menu - JHipster will add entities to the menu here */}
    </>
  );
};

export default EntitiesMenu;
