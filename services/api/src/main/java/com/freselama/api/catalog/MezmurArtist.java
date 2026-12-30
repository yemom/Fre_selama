package com.freselama.api.catalog;

import jakarta.persistence.*;
import java.io.Serializable;
import java.util.Objects;
import java.util.UUID;

@Entity
@Table(name = "mezmur_artists")
public class MezmurArtist {
    @EmbeddedId
    private MezmurArtistId id;

    @ManyToOne(fetch = FetchType.LAZY)
    @MapsId("mezmurId")
    @JoinColumn(name = "mezmur_id")
    private Mezmur mezmur;

    @ManyToOne(fetch = FetchType.EAGER)
    @MapsId("artistId")
    @JoinColumn(name = "artist_id")
    private Artist artist;

    @Column(name = "role_label", nullable = false, length = 64)
    private String roleLabel = "ZEMARI";

    protected MezmurArtist() {}

    public MezmurArtist(Mezmur mezmur, Artist artist, String roleLabel) {
        this.id = new MezmurArtistId(mezmur.getId(), artist.getId());
        this.mezmur = mezmur;
        this.artist = artist;
        this.roleLabel = roleLabel != null && !roleLabel.isBlank() ? roleLabel : "ZEMARI";
    }

    public MezmurArtistId getId() { return id; }
    public Mezmur getMezmur() { return mezmur; }
    public Artist getArtist() { return artist; }
    public String getRoleLabel() { return roleLabel; }

    @Embeddable
    public static class MezmurArtistId implements Serializable {
        @Column(name = "mezmur_id")
        private UUID mezmurId;

        @Column(name = "artist_id")
        private UUID artistId;

        protected MezmurArtistId() {}

        public MezmurArtistId(UUID mezmurId, UUID artistId) {
            this.mezmurId = mezmurId;
            this.artistId = artistId;
        }

        @Override
        public boolean equals(Object o) {
            if (this == o) return true;
            if (!(o instanceof MezmurArtistId that)) return false;
            return Objects.equals(mezmurId, that.mezmurId) && Objects.equals(artistId, that.artistId);
        }

        @Override
        public int hashCode() {
            return Objects.hash(mezmurId, artistId);
        }
    }
}
