Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076071;
	b=rQSBwlvrytCBz+Ad1C9T5H4N3aPFeZcfQef20GzVaYWDnu71LZh22FTSkpFI9I6jPGDL
	 N1Q0GDa69W7Ra5uee37qipZy9l8BagtIHJNmWI/1FyHXCxER41TGrQFjDVMhbu42fnsKF
	 ikhBTGR8BzyYWoadlEJDLQNpjJ8HDRrdDzOWe3oVXJwGb7iz6GleCiUoyFC5FCYnw6zE4
	 GMiddQSIkc112mTwbqtyOYm3azZ0zHMP1dnQxyw+OMLQWJSrPGg80UhXYK9re46ULcGFD
	 lp4unOXM6HndM2RYJA3ktpxNqWCcKvXeqA6obTnPfW34vJ+SztCOwKlrwLD+e1GuKOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076071;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=qDKd6ckWWc5E1nfQvWgGigkLYm3t7adL1srNZbpVo4k=;
	b=fsdT9ebMhFksqEqIznKbTrSP1iMG0pWk2zo85lGrTxMQioYoba/k18tjzzC2PmLS9DBR
	 2cFU/0EugVivE/X8HS2NkLJZenanzL/TfEsIkIq5xPkVdBerQZiVLLAae3NiC6Z1g/ynT
	 v+DfiYxW/JpU9oHrSFE8RRFFUB/jaPokzDplkFoevhhislirZcJVSxG5QN0gB5GxtZO6R
	 7E7BrtCBYl3WUE8p2KUsSgdTJnurZe6zAH6S4kDpLe+kv4rPeXcIHlrKPACuQbpPNsZkI
	 ETc4Jx+Cep1CBGZzTGU5RNrU+Liv5r6v6GNi4WqhFNazxF3bPd61PW3kJYYZwSXY8Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC2DJ2hp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D9F606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:01:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CC2DJ2hp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D21551F00925;
	Mon, 30 Nov 2026 22:01:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076071;
	bh=qDKd6ckWWc5E1nfQvWgGigkLYm3t7adL1srNZbpVo4k=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CC2DJ2hpmFcoEj+Bg46/6BC7Y5Xj9Te6hp9wmXriAzHyaKUieoBfDoEVoCPjWoJdA
	 zkKESTTN8NGRCOSmDSJbm2BNa9vfqARNkMi0gWkEvCIGuaoNAednGeDY92c/tm8zVt
	 /0fl9EieSyw3O0XKFhVtn3oSZRuLj3ba9XPVUu/mG96qA7CCXB3nfgpiz4lEJ2qz4V
	 U/hMfAyRJwxP+2KyTQdQa/Aw/I4zZk++WbATg52VxOfAlZszUFvGkDDZkkT7/InmTX
	 wXB1L8ydsnK2qZlIqYL5HUnUaPZQ9DoVA7XeuHNEzdMzzfdUhrbn58BAywJbBV0wBh
	 wQw4kxPv3kOxA==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 17:00:56 -0500
Subject: [PATCH 3/7] xdrgen: Reject inline struct, enum and union types
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261130-xdrgen-passthru-v1-3-eb16e76fd3ee@kernel.org>
References: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
In-Reply-To: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=23669; i=cel@kernel.org;
 h=from:subject:message-id; bh=KvH4fZkPbIta4vDfuIOU0tcqzAZKfvXJgQhq65OW8zE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDfIiDsWIovLl8KVMnB/8cpCb70ilx5TQelLMX
 JE0DVRgybyJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw3yIgAKCRAzarMzb2Z/
 l1rwD/48e6xptzrCGsiYK5LQocJ6wNm0RVB3GSQl+JQgqYiMXTMMz2+uQiK6l8jUHS6eAlfWbn1
 yZE5/ShK3bgyVK9riOwonzZF8UG8LNi5U9HptxGAmPnOMKbMM4aBfGHGkBJPLKRnsJXBukIAZAb
 c1hJfxB0vxzprHCW/Pdhmw7eSE8P9sGEJkZgNyxGCtGXlfQtND47e8BUUzW/2aNIu3L+HHl6LbH
 qZuvk4KfzsLMveSsLAHLuyI8D2GtJRCjSg50200wZpKSTgqHgclbIWcFrE0z6OZR2EysVOR6Aah
 pLBpOeximIiUbt4/saiNIA+Juqoh0/hVa0/CcKEZLCJbWuVVVuRwX6vRzeHHJEjLhmfCmEPwOEo
 2HczkSijCZC3Fpt690caopputsg+5Yrz6cl6e8TpVUm8TLXzMmwqQxB676KyrWeXRG8rFs0uhCw
 Qtb30zpMBrxN/82yAG/NHofpTgziAPz4rgVtzW3jJHwOBjAbVAufRqR9CmM861JzRrhO7dHlSuw
 P6Ey1Zt2jadXvJMXFJG/vUzE8paQ8YX6DwGbUNhobqMeW0+65bVYKKifmyp6txz1eUPJbOeSw0+
 GS5yzCfifyyhakZm4RPyKnsvD0FIIV34DuPHWh/dMJzGIbwoGxqRTdpZM4UMmxVCe2LD/8Hld6p
 jB2BATh4dmzJqoQ==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

xdrgen accepts a struct, enum or union body in place of a type name,
but has no code to generate one. type_specifier discards the body and
returns a built-in type named after the grammar rule. Most positions
then fail with "Undefined type 'struct_type_spec'", but a procedure
argument or result passes lint and reaches the generators with the
rule name as a type name.

Reject the form in type_specifier, which every position goes through,
and raise a semantic error at the offending source location. No in-tree
.x file uses an inline type.

Add tests/run-tests.sh. It runs a negative case for each kind of
inline type in each of four positions, plus the bad-*.x files, which
had no runner. Any other .x file is a positive case compared against
recorded .out files. The recorded output for test.x is a snapshot of
current behavior, not reviewed output. run-tests.sh --update rewrites
the .out files after a generator fix.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 .../xdrgen/tests/inline-enum-discriminant.err      |   2 +
 .../sunrpc/xdrgen/tests/inline-enum-discriminant.x |   4 +
 .../net/sunrpc/xdrgen/tests/inline-enum-member.err |   2 +
 tools/net/sunrpc/xdrgen/tests/inline-enum-member.x |   3 +
 .../sunrpc/xdrgen/tests/inline-enum-procarg.err    |   2 +
 .../net/sunrpc/xdrgen/tests/inline-enum-procarg.x  |   5 +
 .../sunrpc/xdrgen/tests/inline-enum-typedef.err    |   2 +
 .../net/sunrpc/xdrgen/tests/inline-enum-typedef.x  |   1 +
 .../xdrgen/tests/inline-struct-discriminant.err    |   2 +
 .../xdrgen/tests/inline-struct-discriminant.x      |   4 +
 .../sunrpc/xdrgen/tests/inline-struct-member.err   |   2 +
 .../net/sunrpc/xdrgen/tests/inline-struct-member.x |   3 +
 .../sunrpc/xdrgen/tests/inline-struct-procarg.err  |   2 +
 .../sunrpc/xdrgen/tests/inline-struct-procarg.x    |   5 +
 .../sunrpc/xdrgen/tests/inline-struct-typedef.err  |   2 +
 .../sunrpc/xdrgen/tests/inline-struct-typedef.x    |   1 +
 .../xdrgen/tests/inline-union-discriminant.err     |   2 +
 .../xdrgen/tests/inline-union-discriminant.x       |   4 +
 .../sunrpc/xdrgen/tests/inline-union-member.err    |   2 +
 .../net/sunrpc/xdrgen/tests/inline-union-member.x  |   3 +
 .../sunrpc/xdrgen/tests/inline-union-procarg.err   |   2 +
 .../net/sunrpc/xdrgen/tests/inline-union-procarg.x |   5 +
 .../sunrpc/xdrgen/tests/inline-union-typedef.err   |   2 +
 .../net/sunrpc/xdrgen/tests/inline-union-typedef.x |   1 +
 tools/net/sunrpc/xdrgen/tests/run-tests.sh         |  97 ++++++++++++++++++
 .../net/sunrpc/xdrgen/tests/test.declarations.out  |  16 +++
 tools/net/sunrpc/xdrgen/tests/test.definitions.out |  47 +++++++++
 .../net/sunrpc/xdrgen/tests/test.source-client.out | 112 +++++++++++++++++++++
 .../net/sunrpc/xdrgen/tests/test.source-server.out | 108 ++++++++++++++++++++
 tools/net/sunrpc/xdrgen/xdr_ast.py                 |   6 ++
 30 files changed, 449 insertions(+)

diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-discriminant.err b/tools/net/sunrpc/xdrgen/tests/inline-enum-discriminant.err
new file mode 100644
index 000000000000..c52ac836b210
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-discriminant.err
@@ -0,0 +1,2 @@
+inline-enum-discriminant.x:1:21: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-discriminant.x b/tools/net/sunrpc/xdrgen/tests/inline-enum-discriminant.x
new file mode 100644
index 000000000000..0cb09de312c9
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-discriminant.x
@@ -0,0 +1,4 @@
+union outer switch (enum { A = 0 } d) {
+case 0:
+	int y;
+};
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-member.err b/tools/net/sunrpc/xdrgen/tests/inline-enum-member.err
new file mode 100644
index 000000000000..15b5a7cf42a5
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-member.err
@@ -0,0 +1,2 @@
+inline-enum-member.x:2:2: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-member.x b/tools/net/sunrpc/xdrgen/tests/inline-enum-member.x
new file mode 100644
index 000000000000..633e82c781db
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-member.x
@@ -0,0 +1,3 @@
+struct outer {
+	enum { A = 0 } m;
+};
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-procarg.err b/tools/net/sunrpc/xdrgen/tests/inline-enum-procarg.err
new file mode 100644
index 000000000000..0d022e2d7ac3
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-procarg.err
@@ -0,0 +1,2 @@
+inline-enum-procarg.x:3:9: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-procarg.x b/tools/net/sunrpc/xdrgen/tests/inline-enum-procarg.x
new file mode 100644
index 000000000000..3967c94b9fa3
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-procarg.x
@@ -0,0 +1,5 @@
+program P {
+	version V {
+		int F(enum { A = 0 }) = 1;
+	} = 1;
+} = 100;
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-typedef.err b/tools/net/sunrpc/xdrgen/tests/inline-enum-typedef.err
new file mode 100644
index 000000000000..c38ef33ea1bc
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-typedef.err
@@ -0,0 +1,2 @@
+inline-enum-typedef.x:1:9: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-enum-typedef.x b/tools/net/sunrpc/xdrgen/tests/inline-enum-typedef.x
new file mode 100644
index 000000000000..341a158fac33
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-enum-typedef.x
@@ -0,0 +1 @@
+typedef enum { A = 0 } inline_t;
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-discriminant.err b/tools/net/sunrpc/xdrgen/tests/inline-struct-discriminant.err
new file mode 100644
index 000000000000..dc29e680e2e4
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-discriminant.err
@@ -0,0 +1,2 @@
+inline-struct-discriminant.x:1:21: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-discriminant.x b/tools/net/sunrpc/xdrgen/tests/inline-struct-discriminant.x
new file mode 100644
index 000000000000..555b1eb3cf8f
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-discriminant.x
@@ -0,0 +1,4 @@
+union outer switch (struct { int x; } d) {
+case 0:
+	int y;
+};
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-member.err b/tools/net/sunrpc/xdrgen/tests/inline-struct-member.err
new file mode 100644
index 000000000000..e8e1545cc97a
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-member.err
@@ -0,0 +1,2 @@
+inline-struct-member.x:2:2: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-member.x b/tools/net/sunrpc/xdrgen/tests/inline-struct-member.x
new file mode 100644
index 000000000000..1c584e35fc48
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-member.x
@@ -0,0 +1,3 @@
+struct outer {
+	struct { int x; } m;
+};
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-procarg.err b/tools/net/sunrpc/xdrgen/tests/inline-struct-procarg.err
new file mode 100644
index 000000000000..9511cbe2fb4b
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-procarg.err
@@ -0,0 +1,2 @@
+inline-struct-procarg.x:3:9: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-procarg.x b/tools/net/sunrpc/xdrgen/tests/inline-struct-procarg.x
new file mode 100644
index 000000000000..aa6cb11ce884
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-procarg.x
@@ -0,0 +1,5 @@
+program P {
+	version V {
+		int F(struct { int x; }) = 1;
+	} = 1;
+} = 100;
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-typedef.err b/tools/net/sunrpc/xdrgen/tests/inline-struct-typedef.err
new file mode 100644
index 000000000000..e8a8f36f0c94
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-typedef.err
@@ -0,0 +1,2 @@
+inline-struct-typedef.x:1:9: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-struct-typedef.x b/tools/net/sunrpc/xdrgen/tests/inline-struct-typedef.x
new file mode 100644
index 000000000000..8f6e37864643
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-struct-typedef.x
@@ -0,0 +1 @@
+typedef struct { int x; } inline_t;
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-discriminant.err b/tools/net/sunrpc/xdrgen/tests/inline-union-discriminant.err
new file mode 100644
index 000000000000..3326aa1ad6a7
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-discriminant.err
@@ -0,0 +1,2 @@
+inline-union-discriminant.x:1:21: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-discriminant.x b/tools/net/sunrpc/xdrgen/tests/inline-union-discriminant.x
new file mode 100644
index 000000000000..58b28d8f3299
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-discriminant.x
@@ -0,0 +1,4 @@
+union outer switch (union switch (int e) { case 0: int x; } d) {
+case 0:
+	int y;
+};
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-member.err b/tools/net/sunrpc/xdrgen/tests/inline-union-member.err
new file mode 100644
index 000000000000..74cdb0061a55
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-member.err
@@ -0,0 +1,2 @@
+inline-union-member.x:2:2: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-member.x b/tools/net/sunrpc/xdrgen/tests/inline-union-member.x
new file mode 100644
index 000000000000..c2402639dcd0
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-member.x
@@ -0,0 +1,3 @@
+struct outer {
+	union switch (int d) { case 0: int x; } m;
+};
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-procarg.err b/tools/net/sunrpc/xdrgen/tests/inline-union-procarg.err
new file mode 100644
index 000000000000..a7722c1503db
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-procarg.err
@@ -0,0 +1,2 @@
+inline-union-procarg.x:3:9: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-procarg.x b/tools/net/sunrpc/xdrgen/tests/inline-union-procarg.x
new file mode 100644
index 000000000000..b3a2a0ae0fec
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-procarg.x
@@ -0,0 +1,5 @@
+program P {
+	version V {
+		int F(union switch (int d) { case 0: int x; }) = 1;
+	} = 1;
+} = 100;
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-typedef.err b/tools/net/sunrpc/xdrgen/tests/inline-union-typedef.err
new file mode 100644
index 000000000000..53debfee4827
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-typedef.err
@@ -0,0 +1,2 @@
+inline-union-typedef.x:1:9: semantic error
+inline struct, enum and union types are not supported; define a named type
diff --git a/tools/net/sunrpc/xdrgen/tests/inline-union-typedef.x b/tools/net/sunrpc/xdrgen/tests/inline-union-typedef.x
new file mode 100644
index 000000000000..af872ecd415c
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/inline-union-typedef.x
@@ -0,0 +1 @@
+typedef union switch (int d) { case 0: int x; } inline_t;
diff --git a/tools/net/sunrpc/xdrgen/tests/run-tests.sh b/tools/net/sunrpc/xdrgen/tests/run-tests.sh
new file mode 100755
index 000000000000..c128cf8a6798
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/run-tests.sh
@@ -0,0 +1,97 @@
+#!/bin/bash
+# SPDX-License-Identifier: GPL-2.0
+#
+# NAME.x with a NAME.err file must fail, and the first two lines of its
+# diagnostic must match NAME.err. A bad-*.x file must fail without a
+# traceback. Any other NAME.x is a positive case: the output of each
+# subcommand must match the recorded NAME.*.out file.
+#
+# --update rewrites the .out files from the current tool. Review the
+# diff before committing it.
+#
+# The test.*.out files are a snapshot of unreviewed output, and parts
+# of them do not compile. A generator fix can change them.
+
+set -u
+export TZ=UTC
+
+here=$(cd "$(dirname "$0")" && pwd)
+tool="$here/../xdrgen"
+update=0
+if [ "${1:-}" = "--update" ]; then
+	update=1
+fi
+
+work=$(mktemp -d) || exit 1
+trap 'rm -rf "$work"' EXIT
+
+fails=0
+x=""
+name=""
+
+fail() {
+	echo "FAIL: $x: $*"
+	fails=$((fails + 1))
+}
+
+compare() {
+	local suffix=$1
+	shift
+
+	if ! "$tool" "$@" > "$work/out" 2>&1; then
+		fail "$* exited non-zero"
+		head -n 20 "$work/out"
+		return
+	fi
+	if [ $update -eq 1 ]; then
+		cp "$work/out" "$here/$name.$suffix.out"
+		return
+	fi
+	if ! cmp -s "$work/out" "$here/$name.$suffix.out"; then
+		fail "$suffix output differs"
+		diff -u "$here/$name.$suffix.out" "$work/out" | head -n 40
+	fi
+}
+
+cp "$here"/*.x "$work"/
+# Generated files embed the .x modification time.
+touch -d '2026-01-01T00:00:00Z' "$work"/*.x
+cd "$work" || exit 1
+
+for x in *.x; do
+	name=${x%.x}
+
+	case $name in
+	bad-*)
+		if "$tool" definitions "$x" > /dev/null 2> err; then
+			fail "accepted a negative case"
+		elif grep -q Traceback err; then
+			fail "traceback"
+		fi
+		continue
+		;;
+	esac
+
+	if [ -f "$here/$name.err" ]; then
+		if "$tool" definitions "$x" > /dev/null 2> err; then
+			fail "accepted a negative case"
+			continue
+		fi
+		head -n 2 err > actual
+		if ! cmp -s actual "$here/$name.err"; then
+			fail "diagnostic differs"
+			diff -u "$here/$name.err" actual
+		fi
+		continue
+	fi
+
+	compare definitions definitions "$x"
+	compare declarations declarations "$x"
+	compare source-server source --peer server "$x"
+	compare source-client source --peer client "$x"
+done
+
+if [ $fails -eq 0 ]; then
+	echo "all xdrgen cases passed"
+fi
+exit $((fails > 0))
diff --git a/tools/net/sunrpc/xdrgen/tests/test.declarations.out b/tools/net/sunrpc/xdrgen/tests/test.declarations.out
new file mode 100644
index 000000000000..55d2e3ce88c0
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/test.declarations.out
@@ -0,0 +1,16 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Generated by xdrgen. Manual edits will be lost. */
+/* XDR specification file: test.x */
+/* XDR specification modification time: Thu Jan  1 00:00:00 2026 */
+
+#ifndef _LINUX_XDRGEN_TEST_DECL_H
+#define _LINUX_XDRGEN_TEST_DECL_H
+
+#include <linux/types.h>
+
+#include <linux/sunrpc/xdr.h>
+#include <linux/sunrpc/xdrgen/_defs.h>
+#include <linux/sunrpc/xdrgen/_builtins.h>
+#include <linux/sunrpc/xdrgen/test.h>
+
+#endif /* _LINUX_XDRGEN_TEST_DECL_H */
diff --git a/tools/net/sunrpc/xdrgen/tests/test.definitions.out b/tools/net/sunrpc/xdrgen/tests/test.definitions.out
new file mode 100644
index 000000000000..7811320e8c6d
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/test.definitions.out
@@ -0,0 +1,47 @@
+/* SPDX-License-Identifier: GPL-2.0 */
+/* Generated by xdrgen. Manual edits will be lost. */
+/* XDR specification file: test.x */
+/* XDR specification modification time: Thu Jan  1 00:00:00 2026 */
+
+#ifndef _LINUX_XDRGEN_TEST_DEF_H
+#define _LINUX_XDRGEN_TEST_DEF_H
+
+#include <linux/types.h>
+#include <linux/sunrpc/xdrgen/_defs.h>
+
+enum { MAXUSERNAME = 32 };
+
+enum { MAXFILELEN = 65535 };
+
+enum { MAXNAMELEN = 255 };
+
+enum filekind {
+	TEXT = 0,
+	DATA = 1,
+	EXEC = 2,
+};
+
+typedef enum filekind filekind;
+
+struct filetype {
+	filekind kind;
+	union {
+		char * creator;
+		char * interpretor;
+	} u;
+};
+
+struct file {
+	string filename;
+	struct filetype type;
+	string owner;
+	opaque data;
+};
+
+#define NONE_filekind_sz                (XDR_int)
+#define NONE_filetype_sz                \
+	(NONE_filekind_sz + XDR_unsigned_int + XDR_QUADLEN(MAXNAMELEN))
+#define NONE_file_sz                    \
+	(XDR_unsigned_int + XDR_QUADLEN(MAXNAMELEN) + NONE_filetype_sz + XDR_unsigned_int + XDR_QUADLEN(MAXUSERNAME) + XDR_unsigned_int + XDR_QUADLEN(MAXFILELEN))
+
+#endif /* _LINUX_XDRGEN_TEST_DEF_H */
diff --git a/tools/net/sunrpc/xdrgen/tests/test.source-client.out b/tools/net/sunrpc/xdrgen/tests/test.source-client.out
new file mode 100644
index 000000000000..d4c74b0f9be0
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/test.source-client.out
@@ -0,0 +1,112 @@
+// SPDX-License-Identifier: GPL-2.0
+// Generated by xdrgen. Manual edits will be lost.
+// XDR specification file: test.x
+// XDR specification modification time: Thu Jan  1 00:00:00 2026
+
+#include <linux/types.h>
+
+#include <linux/sunrpc/xdr.h>
+#include <linux/sunrpc/xdrgen/_defs.h>
+#include <linux/sunrpc/xdrgen/_builtins.h>
+
+#include <linux/sunrpc/clnt.h>
+
+static bool __maybe_unused
+xdrgen_encode_filekind(struct xdr_stream *xdr, filekind value)
+{
+	return xdr_stream_encode_u32(xdr, value) == XDR_UNIT;
+}
+
+static bool __maybe_unused
+xdrgen_encode_filetype(struct xdr_stream *xdr, const struct filetype *ptr)
+{
+	if (!xdrgen_encode_filekind(xdr, ptr->kind))
+		return false;
+	switch (ptr->kind) {
+	case DATA:
+		if (!xdrgen_encode_string(xdr, ptr->u.creator, ))
+			return false;
+		break;
+	case EXEC:
+		if (!xdrgen_encode_string(xdr, ptr->u.interpretor, ))
+			return false;
+		break;
+	default:
+		break;
+	}
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_encode_file(struct xdr_stream *xdr, const struct file *value)
+{
+	if (value->filename.len > MAXNAMELEN)
+		return false;
+	if (xdr_stream_encode_opaque(xdr, value->filename.data, value->filename.len) < 0)
+		return false;
+	if (!xdrgen_encode_filetype(xdr, &value->type))
+		return false;
+	if (value->owner.len > MAXUSERNAME)
+		return false;
+	if (xdr_stream_encode_opaque(xdr, value->owner.data, value->owner.len) < 0)
+		return false;
+	if (value->data.len > MAXFILELEN)
+		return false;
+	if (xdr_stream_encode_opaque(xdr, value->data.data, value->data.len) < 0)
+		return false;
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_decode_filekind(struct xdr_stream *xdr, filekind *ptr)
+{
+	u32 val;
+
+	if (xdr_stream_decode_u32(xdr, &val) < 0)
+		return false;
+	/* Compiler may optimize to a range check for dense enums */
+	switch (val) {
+	case TEXT:
+	case DATA:
+	case EXEC:
+		break;
+	default:
+		return false;
+	}
+	*ptr = val;
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_decode_filetype(struct xdr_stream *xdr, struct filetype *ptr)
+{
+	if (!xdrgen_decode_filekind(xdr, &ptr->kind))
+		return false;
+	switch (ptr->kind) {
+	case DATA:
+		if (!xdrgen_decode_string(xdr, (struct string *)ptr->u.creator, ))
+			return false;
+		break;
+	case EXEC:
+		if (!xdrgen_decode_string(xdr, (struct string *)ptr->u.interpretor, ))
+			return false;
+		break;
+	default:
+		break;
+	}
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_decode_file(struct xdr_stream *xdr, struct file *ptr)
+{
+	if (!xdrgen_decode_string(xdr, (string *)ptr, MAXNAMELEN))
+		return false;
+	if (!xdrgen_decode_filetype(xdr, &ptr->type))
+		return false;
+	if (!xdrgen_decode_string(xdr, (string *)ptr, MAXUSERNAME))
+		return false;
+	if (!xdrgen_decode_opaque(xdr, &ptr->data, MAXFILELEN))
+		return false;
+	return true;
+}
diff --git a/tools/net/sunrpc/xdrgen/tests/test.source-server.out b/tools/net/sunrpc/xdrgen/tests/test.source-server.out
new file mode 100644
index 000000000000..cb0329da6c7b
--- /dev/null
+++ b/tools/net/sunrpc/xdrgen/tests/test.source-server.out
@@ -0,0 +1,108 @@
+// SPDX-License-Identifier: GPL-2.0
+// Generated by xdrgen. Manual edits will be lost.
+// XDR specification file: test.x
+// XDR specification modification time: Thu Jan  1 00:00:00 2026
+
+#include <linux/sunrpc/svc.h>
+
+#include "noprogxdr_gen.h"
+
+static bool __maybe_unused
+xdrgen_decode_filekind(struct xdr_stream *xdr, filekind *ptr)
+{
+	u32 val;
+
+	if (xdr_stream_decode_u32(xdr, &val) < 0)
+		return false;
+	/* Compiler may optimize to a range check for dense enums */
+	switch (val) {
+	case TEXT:
+	case DATA:
+	case EXEC:
+		break;
+	default:
+		return false;
+	}
+	*ptr = val;
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_decode_filetype(struct xdr_stream *xdr, struct filetype *ptr)
+{
+	if (!xdrgen_decode_filekind(xdr, &ptr->kind))
+		return false;
+	switch (ptr->kind) {
+	case DATA:
+		if (!xdrgen_decode_string(xdr, (struct string *)ptr->u.creator, ))
+			return false;
+		break;
+	case EXEC:
+		if (!xdrgen_decode_string(xdr, (struct string *)ptr->u.interpretor, ))
+			return false;
+		break;
+	default:
+		break;
+	}
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_decode_file(struct xdr_stream *xdr, struct file *ptr)
+{
+	if (!xdrgen_decode_string(xdr, (string *)ptr, MAXNAMELEN))
+		return false;
+	if (!xdrgen_decode_filetype(xdr, &ptr->type))
+		return false;
+	if (!xdrgen_decode_string(xdr, (string *)ptr, MAXUSERNAME))
+		return false;
+	if (!xdrgen_decode_opaque(xdr, &ptr->data, MAXFILELEN))
+		return false;
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_encode_filekind(struct xdr_stream *xdr, filekind value)
+{
+	return xdr_stream_encode_u32(xdr, value) == XDR_UNIT;
+}
+
+static bool __maybe_unused
+xdrgen_encode_filetype(struct xdr_stream *xdr, const struct filetype *ptr)
+{
+	if (!xdrgen_encode_filekind(xdr, ptr->kind))
+		return false;
+	switch (ptr->kind) {
+	case DATA:
+		if (!xdrgen_encode_string(xdr, ptr->u.creator, ))
+			return false;
+		break;
+	case EXEC:
+		if (!xdrgen_encode_string(xdr, ptr->u.interpretor, ))
+			return false;
+		break;
+	default:
+		break;
+	}
+	return true;
+}
+
+static bool __maybe_unused
+xdrgen_encode_file(struct xdr_stream *xdr, const struct file *value)
+{
+	if (value->filename.len > MAXNAMELEN)
+		return false;
+	if (xdr_stream_encode_opaque(xdr, value->filename.data, value->filename.len) < 0)
+		return false;
+	if (!xdrgen_encode_filetype(xdr, &value->type))
+		return false;
+	if (value->owner.len > MAXUSERNAME)
+		return false;
+	if (xdr_stream_encode_opaque(xdr, value->owner.data, value->owner.len) < 0)
+		return false;
+	if (value->data.len > MAXFILELEN)
+		return false;
+	if (xdr_stream_encode_opaque(xdr, value->data.data, value->data.len) < 0)
+		return false;
+	return true;
+}
diff --git a/tools/net/sunrpc/xdrgen/xdr_ast.py b/tools/net/sunrpc/xdrgen/xdr_ast.py
index a57b5f42da1f..643b64fba3f8 100644
--- a/tools/net/sunrpc/xdrgen/xdr_ast.py
+++ b/tools/net/sunrpc/xdrgen/xdr_ast.py
@@ -624,6 +624,12 @@ class ParseToAst(Transformer):
             return _XdrDefinedType(type_name=name)
 
         name = children[0].data.value
+        if name in ("enum_type_spec", "struct_type_spec", "union_type_spec"):
+            raise XdrSemanticError(
+                "inline struct, enum and union types are not supported; "
+                "define a named type",
+                children[0].meta,
+            )
         return _XdrBuiltInType(type_name=name)
 
     def constant_def(self, children):

-- 
2.56.0

