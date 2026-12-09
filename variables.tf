variable "dms_event_subscriptions" {
  description = <<EOT
Map of dms_event_subscriptions, attributes below
Required:
    - event_categories
    - name
    - sns_topic_arn
    - source_type
Optional:
    - enabled
    - region
    - source_ids
    - tags
    - tags_all
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - update (optional)
EOT

  type = map(object({
    event_categories = set(string)
    name             = string
    sns_topic_arn    = string
    source_type      = string
    enabled          = optional(bool)
    region           = optional(string)
    source_ids       = optional(set(string))
    tags             = optional(map(string))
    tags_all         = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      update = optional(string)
    }))
  }))
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

