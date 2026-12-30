export type WorkflowStatus =
  | "DRAFT"
  | "SUBMITTED_FOR_REVIEW"
  | "UNDER_REVIEW"
  | "CHANGES_REQUESTED"
  | "REJECTED"
  | "APPROVED"
  | "PUBLISHED"
  | "WITHDRAWN";

export type RenditionType = "ORIGINAL" | "TRANSLATION" | "TRANSLITERATION";

export type SectionType =
  | "INTRO"
  | "VERSE"
  | "CHORUS"
  | "REFRAIN"
  | "RESPONSE"
  | "BRIDGE"
  | "DOXOLOGY"
  | "OUTRO"
  | "OTHER";

export type AccountStatus = "ACTIVE" | "SUSPENDED" | "DEACTIVATED";

export interface UserSummary {
  id: string;
  email: string;
  fullName: string;
  phoneNumber?: string;
  preferredLanguage: string;
  active: boolean;
  status: AccountStatus;
  mustChangePassword?: boolean;
  roles: string[];
  permissions: string[];
  createdAt?: string;
  updatedAt?: string;
}

export interface PermissionDto {
  id: string;
  code: string;
  description?: string;
}

export interface AuthResponse {
  accessToken: string;
  refreshToken: string;
  expiresInMs: number;
  user: UserSummary;
}

export interface LanguageDto {
  id: string;
  code: string;
  name: string;
  nativeName: string;
  scriptType: string;
  rtl: boolean;
  active: boolean;
  displayOrder: number;
}

export interface CategoryDto {
  id: string;
  slug: string;
  name: string;
  nativeName: string;
  description?: string;
  displayOrder: number;
  active: boolean;
}

export interface ArtistDto {
  id: string;
  name: string;
  nativeName?: string;
  biography?: string;
  active: boolean;
}

export interface LyricSectionDto {
  id?: string;
  sectionNumber: number;
  sectionType: SectionType;
  textContent: string;
  displayOrder: number;
}

export interface RenditionDto {
  id?: string;
  languageCode: string;
  languageName?: string;
  languageNativeName?: string;
  renditionType: RenditionType;
  title: string;
  subtitle?: string;
  publicationVersion?: number;
  verified: boolean;
  sections: LyricSectionDto[];
}

export interface MezmurSummaryDto {
  id: string;
  slug: string;
  primaryTitle: string;
  alternativeTitle?: string;
  description?: string;
  category?: CategoryDto;
  workflowStatus: WorkflowStatus;
  currentVersion: number;
  canCopyShare: boolean;
  featured: boolean;
  availableLanguages: string[];
  updatedAt: string;
}

export interface MezmurDetailDto {
  id: string;
  slug: string;
  primaryTitle: string;
  alternativeTitle?: string;
  description?: string;
  category?: CategoryDto;
  workflowStatus: WorkflowStatus;
  currentVersion: number;
  currentPublishedRevisionId?: string;
  sourceAttribution?: string;
  copyrightNote?: string;
  canCopyShare: boolean;
  featured: boolean;
  rejectionReason?: string;
  artists: {
    artistId: string;
    name: string;
    nativeName?: string;
    roleLabel: string;
  }[];
  renditions: RenditionDto[];
  createdAt: string;
  updatedAt: string;
}

export interface RevisionDto {
  id: string;
  mezmurId: string;
  revisionNumber: number;
  publishedAt: string;
  checksum: string;
  changeSummary?: string;
  contentSnapshot: string;
}

export interface ContributionDto {
  id: string;
  submittedBy?: string;
  mezmurId?: string;
  title: string;
  languageCode: string;
  lyricText: string;
  sourceInfo?: string;
  status: "PENDING" | "UNDER_REVIEW" | "APPROVED" | "REJECTED";
  reviewNotes?: string;
  createdAt: string;
}

export interface AuditLogDto {
  id: string;
  actorEmail?: string;
  action: string;
  entityType: string;
  entityId?: string;
  details?: string;
  createdAt: string;
}

export interface SyncAnalyticsDto {
  latestCursor: number;
  totalChangeEvents: number;
  registeredDevices: number;
  publishedMezmurs: number;
}

export interface PageResponse<T> {
  items: T[];
  page: number;
  size: number;
  totalElements: number;
  totalPages: number;
  hasNext: boolean;
}


