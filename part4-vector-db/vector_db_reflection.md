## Vector DB Use Case

A traditional keyword-based search is not sufficient for searching large legal contracts using natural language queries. Keyword systems depend on exact matches, so they fail when different wording is used for the same concept. For example, “termination clauses” may not match “contract cancellation terms,” even though they mean the same thing.

Legal documents are complex and unstructured, making keyword search unreliable. It can either return too many irrelevant results or miss important sections completely.

A vector database solves this by enabling semantic search. It converts both documents and queries into embeddings, which capture meaning rather than exact words. This allows the system to find contextually similar content even when wording differs.

Contracts would be split into smaller chunks and converted into embeddings stored in a vector database. When a query is entered, it is also embedded and compared to stored vectors to retrieve the most relevant sections.

Thus, vector databases make search more accurate, context-aware, and useful for real-world legal applications.
