package com.freselama.api.sync;

import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;
import java.util.UUID;

public interface DeviceInstallationRepository extends JpaRepository<DeviceInstallation, UUID> {
    Optional<DeviceInstallation> findByDeviceIdentifier(String deviceIdentifier);
}
