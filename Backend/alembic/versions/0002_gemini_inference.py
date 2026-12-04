from collections.abc import Sequence

import sqlalchemy as sa

from alembic import op

revision: str = "0002_gemini_inference"
down_revision: str | None = "0001_initial"
branch_labels: str | Sequence[str] | None = None
depends_on: str | Sequence[str] | None = None


def upgrade() -> None:
    op.add_column(
        "diagnostics",
        sa.Column("error_code", sa.String(), nullable=True),
    )
    op.add_column(
        "diagnostics",
        sa.Column("inference_source", sa.String(), nullable=True),
    )


def downgrade() -> None:
    op.drop_column("diagnostics", "inference_source")
    op.drop_column("diagnostics", "error_code")
