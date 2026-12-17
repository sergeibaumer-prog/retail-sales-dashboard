let
    // Set OrdersPath to the CSV file path using a text parameter.
    Source = Csv.Document(
        File.Contents(OrdersPath),
        [Delimiter = ",", Encoding = 65001, QuoteStyle = QuoteStyle.Csv]
    ),
    Headers = Table.PromoteHeaders(Source, [PromoteAllScalars = true]),
    Typed = Table.TransformColumnTypes(
        Headers,
        {
            {"Order ID", type text},
            {"Order Date", type date},
            {"Order Month", type text},
            {"Region", type text},
            {"Channel", type text},
            {"Product", type text},
            {"Category", type text},
            {"Units", Int64.Type},
            {"Unit Price EUR", type number},
            {"Unit Cost EUR", type number},
            {"Discount Pct", type number},
            {"Gross Sales EUR", type number},
            {"Net Revenue EUR", type number},
            {"COGS EUR", type number},
            {"Gross Profit EUR", type number}
        },
        "en-US"
    )
in
    Typed

