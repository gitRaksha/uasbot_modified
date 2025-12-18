FROM turtlebot3_humble_full

COPY patches/ /tmp/uasbot_patches/patches/
COPY scripts/ /tmp/uasbot_patches/scripts/

RUN chmod +x /tmp/uasbot_patches/scripts/*.sh

# Create entrypoint that applies patches
RUN echo '#!/bin/bash\n\
if [ ! -f /root/.patches_applied ]; then\n\
  echo "Applying UASBot patches..."\n\
  cd /tmp/uasbot_patches/patches\n\
  export TB3_WS=/root/tb3_ws\n\
  ./../scripts/apply_patches.sh\n\
  touch /root/.patches_applied\n\
  echo "Patches applied!"\n\
fi\n\
exec /bin/bash' > /entrypoint.sh && \
    chmod +x /entrypoint.sh

ENTRYPOINT ["/entrypoint.sh"]
