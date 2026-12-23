export type Json =
  | string
  | number
  | boolean
  | null
  | { [key: string]: Json | undefined }
  | Json[]

export type Database = {
  // Allows to automatically instantiate createClient with right options
  // instead of createClient<Database, { PostgrestVersion: 'XX' }>(URL, KEY)
  __InternalSupabase: {
    PostgrestVersion: "17.1"
  }
  public: {
    Tables: {
      learning_checklist_items: {
        Row: {
          id: string
          label: string
          learning_day_id: string
          position: number
          required: boolean
        }
        Insert: {
          id?: string
          label: string
          learning_day_id: string
          position: number
          required?: boolean
        }
        Update: {
          id?: string
          label?: string
          learning_day_id?: string
          position?: number
          required?: boolean
        }
        Relationships: [
          {
            foreignKeyName: "learning_checklist_items_learning_day_id_fkey"
            columns: ["learning_day_id"]
            isOneToOne: false
            referencedRelation: "learning_days"
            referencedColumns: ["id"]
          },
        ]
      }
      learning_day_index: {
        Row: {
          day_number: number
          id: string
          month_number: number
        }
        Insert: {
          day_number: number
          id: string
          month_number: number
        }
        Update: {
          day_number?: number
          id?: string
          month_number?: number
        }
        Relationships: [
          {
            foreignKeyName: "learning_day_index_id_fkey"
            columns: ["id"]
            isOneToOne: true
            referencedRelation: "learning_days"
            referencedColumns: ["id"]
          },
        ]
      }
      learning_days: {
        Row: {
          code_language: string | null
          created_at: string
          day_number: number
          expected_output: string | null
          id: string
          lesson_content: Json
          month_number: number
          published: boolean
          starter_code: string | null
          summary: string | null
          title: string
          updated_at: string
          video_url: string | null
          video_resources: Json
        }
        Insert: {
          code_language?: string | null
          created_at?: string
          day_number: number
          expected_output?: string | null
          id?: string
          lesson_content?: Json
          month_number: number
          published?: boolean
          starter_code?: string | null
          summary?: string | null
          title: string
          updated_at?: string
          video_url?: string | null
          video_resources?: Json
        }
        Update: {
          code_language?: string | null
          created_at?: string
          day_number?: number
          expected_output?: string | null
          id?: string
          lesson_content?: Json
          month_number?: number
          published?: boolean
          starter_code?: string | null
          summary?: string | null
          title?: string
          updated_at?: string
          video_url?: string | null
          video_resources?: Json
        }
        Relationships: []
      }
      optional_chapters: {
        Row: {
          chapter_number: number
          course_id: string
          created_at: string
          estimated_minutes: number
          id: string
          lesson_content: Json
          published: boolean
          slug: string
          summary: string
          title: string
          updated_at: string
          video_resources: Json
        }
        Insert: {
          chapter_number: number
          course_id: string
          created_at?: string
          estimated_minutes?: number
          id?: string
          lesson_content?: Json
          published?: boolean
          slug: string
          summary?: string
          title: string
          updated_at?: string
          video_resources?: Json
        }
        Update: {
          chapter_number?: number
          course_id?: string
          created_at?: string
          estimated_minutes?: number
          id?: string
          lesson_content?: Json
          published?: boolean
          slug?: string
          summary?: string
          title?: string
          updated_at?: string
          video_resources?: Json
        }
        Relationships: [
          {
            foreignKeyName: "optional_chapters_course_id_fkey"
            columns: ["course_id"]
            isOneToOne: false
            referencedRelation: "optional_courses"
            referencedColumns: ["id"]
          },
        ]
      }
      optional_courses: {
        Row: {
          created_at: string
          description: string
          estimated_minutes: number
          id: string
          level: string
          position: number
          published: boolean
          slug: string
          subtitle: string | null
          title: string
          updated_at: string
        }
        Insert: {
          created_at?: string
          description?: string
          estimated_minutes?: number
          id: string
          level?: string
          position?: number
          published?: boolean
          slug: string
          subtitle?: string | null
          title: string
          updated_at?: string
        }
        Update: {
          created_at?: string
          description?: string
          estimated_minutes?: number
          id?: string
          level?: string
          position?: number
          published?: boolean
          slug?: string
          subtitle?: string | null
          title?: string
          updated_at?: string
        }
        Relationships: []
      }
      profiles: {
        Row: {
          avatar_url: string | null
          created_at: string
          full_name: string
          id: string
          updated_at: string
        }
        Insert: {
          avatar_url?: string | null
          created_at?: string
          full_name?: string
          id: string
          updated_at?: string
        }
        Update: {
          avatar_url?: string | null
          created_at?: string
          full_name?: string
          id?: string
          updated_at?: string
        }
        Relationships: []
      }
      user_optional_chapter_progress: {
        Row: {
          chapter_id: string
          completed_at: string
          course_id: string
          user_id: string
        }
        Insert: {
          chapter_id: string
          completed_at?: string
          course_id: string
          user_id: string
        }
        Update: {
          chapter_id?: string
          completed_at?: string
          course_id?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "user_optional_chapter_progress_chapter_id_fkey"
            columns: ["chapter_id"]
            isOneToOne: false
            referencedRelation: "optional_chapters"
            referencedColumns: ["id"]
          },
          {
            foreignKeyName: "user_optional_chapter_progress_course_id_fkey"
            columns: ["course_id"]
            isOneToOne: false
            referencedRelation: "optional_courses"
            referencedColumns: ["id"]
          },
        ]
      }
      user_day_progress: {
        Row: {
          checklist_state: Json
          code: string | null
          completed_at: string | null
          learning_day_id: string
          notes: string | null
          updated_at: string
          user_id: string
        }
        Insert: {
          checklist_state?: Json
          code?: string | null
          completed_at?: string | null
          learning_day_id: string
          notes?: string | null
          updated_at?: string
          user_id: string
        }
        Update: {
          checklist_state?: Json
          code?: string | null
          completed_at?: string | null
          learning_day_id?: string
          notes?: string | null
          updated_at?: string
          user_id?: string
        }
        Relationships: [
          {
            foreignKeyName: "user_day_progress_learning_day_id_fkey"
            columns: ["learning_day_id"]
            isOneToOne: false
            referencedRelation: "learning_days"
            referencedColumns: ["id"]
          },
        ]
      }
    }
    Views: {
      [_ in never]: never
    }
    Functions: {
      can_access_learning_day: { Args: { p_day_number: number }; Returns: boolean }
      create_api_link_code: { Args: { p_ttl_seconds?: number }; Returns: string }
      list_my_api_links: {
        Args: Record<string, never>
        Returns: {
          client_id: string
          label: string
          key_prefix: string
          external_user_id: string
          linked_at: string
        }[]
      }
      revoke_my_api_link: { Args: { p_client_id: string }; Returns: number }
    }
    Enums: {
      [_ in never]: never
    }
    CompositeTypes: {
      [_ in never]: never
    }
  }
}

type DatabaseWithoutInternals = Omit<Database, "__InternalSupabase">

type DefaultSchema = DatabaseWithoutInternals[Extract<keyof Database, "public">]

export type Tables<
  DefaultSchemaTableNameOrOptions extends
    | keyof (DefaultSchema["Tables"] & DefaultSchema["Views"])
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
        DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? (DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"] &
      DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Views"])[TableName] extends {
      Row: infer R
    }
    ? R
    : never
  : DefaultSchemaTableNameOrOptions extends keyof (DefaultSchema["Tables"] &
        DefaultSchema["Views"])
    ? (DefaultSchema["Tables"] &
        DefaultSchema["Views"])[DefaultSchemaTableNameOrOptions] extends {
        Row: infer R
      }
      ? R
      : never
    : never

export type TablesInsert<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Insert: infer I
    }
    ? I
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Insert: infer I
      }
      ? I
      : never
    : never

export type TablesUpdate<
  DefaultSchemaTableNameOrOptions extends
    | keyof DefaultSchema["Tables"]
    | { schema: keyof DatabaseWithoutInternals },
  TableName extends (DefaultSchemaTableNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"]
    : never) = never,
> = DefaultSchemaTableNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaTableNameOrOptions["schema"]]["Tables"][TableName] extends {
      Update: infer U
    }
    ? U
    : never
  : DefaultSchemaTableNameOrOptions extends keyof DefaultSchema["Tables"]
    ? DefaultSchema["Tables"][DefaultSchemaTableNameOrOptions] extends {
        Update: infer U
      }
      ? U
      : never
    : never

export type Enums<
  DefaultSchemaEnumNameOrOptions extends
    | keyof DefaultSchema["Enums"]
    | { schema: keyof DatabaseWithoutInternals },
  EnumName extends (DefaultSchemaEnumNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"]
    : never) = never,
> = DefaultSchemaEnumNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[DefaultSchemaEnumNameOrOptions["schema"]]["Enums"][EnumName]
  : DefaultSchemaEnumNameOrOptions extends keyof DefaultSchema["Enums"]
    ? DefaultSchema["Enums"][DefaultSchemaEnumNameOrOptions]
    : never

export type CompositeTypes<
  PublicCompositeTypeNameOrOptions extends
    | keyof DefaultSchema["CompositeTypes"]
    | { schema: keyof DatabaseWithoutInternals },
  CompositeTypeName extends (PublicCompositeTypeNameOrOptions extends {
    schema: keyof DatabaseWithoutInternals
  }
    ? keyof DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"]
    : never) = never,
> = PublicCompositeTypeNameOrOptions extends {
  schema: keyof DatabaseWithoutInternals
}
  ? DatabaseWithoutInternals[PublicCompositeTypeNameOrOptions["schema"]]["CompositeTypes"][CompositeTypeName]
  : PublicCompositeTypeNameOrOptions extends keyof DefaultSchema["CompositeTypes"]
    ? DefaultSchema["CompositeTypes"][PublicCompositeTypeNameOrOptions]
    : never

export const Constants = {
  public: {
    Enums: {},
  },
} as const
