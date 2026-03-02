"""add lastname column to users"""

from yoyo import step

__depends__ = {'0001_create_users_table'}

steps = [
    step(
        """
        ALTER TABLE users
        ADD COLUMN lastname VARCHAR(100);
        """,
        """
        ALTER TABLE users
        DROP COLUMN lastname;
        """
    )
]
