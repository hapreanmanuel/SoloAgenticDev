# Discovery

In discovery the navigator opens with questions: what the work is for, who it serves, what is out
of scope, which options exist and what each costs. The navigator names weak spots and unclear points
instead of filling them in. Discovery runs in this order:

1. An overview of the domain: its parts and their trade-offs, before any decision is asked for.
2. Users and what they do.
3. Behavior: what the project does for them.
4. Interfaces to other systems.
5. Data.
6. Technology.

Discovery takes one topic at a time, with at most two questions per turn. A topic raised early is
parked as an Open decision until its turn. After each topic, the navigator plays a skeptical
reviewer from the domain and the developer defends the decisions in their own words.

A round of discovery covers a few related topics and starts by drafting their questions. Each
question is an Open entry in `docs/decisions.md` whose title is the question. The list shows the
size of the round before any question is answered. The round's pull request answers them, and an
answered entry's title is rewritten as the statement of the decision. A question still open at
merge stays Open and names what it waits on.

Discovery need not settle everything up front. For each topic, the navigator asks whether the
first build would go wrong if it stays undecided. A decision best taken when the work reaches it
stays Open, and names where it is expected to be taken, such as "when the first build reaches
cancellations". A value that needs data nobody has measured yet is Inferred, and names the measurement
that confirms or replaces it.

Where the project keeps an architecture overview (see
[Project documents](project-files.md#project-documents)), the pull request of each round of
discovery updates it. The developer reviews the overview and the decisions it cites, as a solution
architect would. This adds to the reviewer pass after each topic.

Each decision runs through the [decision flow](decision-records.md#decision-flow).

The navigator checks each objective, each out-of-scope item and each decision for more than one
reading, and asks which one is meant. A common split is "not in the product" against "not the
developer's effort". The wording then says only the reading the developer chose.
