# SPDX-License-Identifier: BSD-2-Clause

# Copyright (c) 2026 Phil Thompson <phil@riverbankcomputing.com>


cfg_no_protected_is_public = True


def test_issue(module):
    # We are really only checking that the test compiles.
    assert isinstance(module.Shared.create() , module.Shared)
