// Synthetic example. Keep the source timeline as a separate query/table;
// this output is only the latest row per synthetic order key.
let
    Source = SyntheticFollowupReplies,
    Required = {"SyntheticOrderKey", "ReplyReceivedAt", "StatusText", "ReceivedFlag"},
    Missing = List.Difference(Required, Table.ColumnNames(Source)),
    Checked = if List.Count(Missing) > 0 then error "Synthetic follow-up sample has an incomplete schema." else Source,
    Typed = Table.TransformColumnTypes(Checked, {
        {"SyntheticOrderKey", type text}, {"ReplyReceivedAt", type datetime},
        {"StatusText", type text}, {"ReceivedFlag", type logical}
    }, "en-US"),
    CleanText = Table.TransformColumns(Typed, {
        {"StatusText", each Text.Trim(Text.Clean(_)), type text}
    }),
    Grouped = Table.Group(CleanText, {"SyntheticOrderKey"}, {
        {"LatestUpdate", each Table.FirstN(Table.Sort(_, {{"ReplyReceivedAt", Order.Descending}}), 1), type table}
    }),
    Expanded = Table.ExpandTableColumn(Grouped, "LatestUpdate",
        {"ReplyReceivedAt", "StatusText", "ReceivedFlag"},
        {"LatestReplyAt", "LatestStatusText", "ReceivedFlag"})
in
    Expanded
