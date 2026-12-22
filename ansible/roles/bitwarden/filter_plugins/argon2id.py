from ansible.errors import AnsibleFilterError
from argon2.low_level import Type, hash_secret


def argon2id_hash(secret, salt):
    if not isinstance(secret, str) or not secret:
        raise AnsibleFilterError("The admin token must be a non-empty string")
    if not isinstance(salt, str) or len(salt) < 16:
        raise AnsibleFilterError("The Argon2id salt must be at least 16 characters")

    return hash_secret(
        secret.encode("utf-8"),
        salt.encode("utf-8"),
        time_cost=3,
        memory_cost=65540,
        parallelism=4,
        hash_len=32,
        type=Type.ID,
    ).decode("ascii")


class FilterModule:
    def filters(self):
        return {"argon2id_hash": argon2id_hash}
