Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076068;
	b=lmkNMLE4ZtjQds7ICJjZo9wKdC09AGxkPQ/JfoEaMdsjZYSrs0yHs+70TCZHYZrqjkPN
	 QB5xQEpcjSVMwIY74E/cKtvqMY97nzURHnmz17QRb2YfPBULIhiwnSxqmAXpePkxAnU57
	 FOGo5D+mqrqAAx/9TmytikoR2D7JNzuajz4UAbQdkTNn5aozTyPHWG2ydDwyyHIrZo0YW
	 2Qil8gC1G0Czm/3ByU9JTowII7HiKj+sMrSUUGU1H4bhCs3mU/3n4IY7TRuIwLqyNbNl5
	 Q4lnxyZS/8ZU1tLKiIx4Pbsr7oErSH6LC6ZQAQY4Rs0FFZE351PmU4UmI0K1ItegKuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076068;
	h=Received:DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=pYlSGQcVPjiVwCVO/IeJesjvmKg9Ew1/8UX8WK+YAZE=;
	b=DgvObny+/GgO8r/W3zwUB0goZ/w/fbkebGzgD4R5LxnU7QrGM8zIwicrJUBPUdaOVskX
	 CPALUdQlL/UGOSRAAjraRXK+LtoohiK21ZBj7aFsUOuAd7slpw2bTfhuf2X3d/bZ+QQsW
	 n/yTLLe8hWw1EoYaCW7gWRWhNxrHdCLG5o14jE0mrTtm7Fzl2xTOSIisDKuZafhRzWorY
	 OmBFUla25DnGlZi3HlpJlZHd1ZUKIZJlK5USaRL/hvr5UKrAul7XB0/GzZ7150E6RKaYa
	 G+hWm/veKne35c3o9M70MA/HB6Mnvfpns1W0GPEN4j0XPoTT1kl8d8MZ1KKqwFb3JYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIQZCah2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12530606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:01:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gIQZCah2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 62B701F000C1;
	Mon, 30 Nov 2026 22:01:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076067;
	bh=pYlSGQcVPjiVwCVO/IeJesjvmKg9Ew1/8UX8WK+YAZE=;
	h=From:Subject:Date:To:Cc;
	b=gIQZCah2VwJi81rAb1Qdmj5RleeR8S8/NGRbW5pCwX1+HBcd1oNVtATDmMJ6LC9+6
	 AsO6szuzn/kZBed18NY0/6XntlsJEyJILKM940Jdu0teiILZ/5Inh/ossqjTmnmqVk
	 vxdcbQ54LTDbmjmbwczWHZilHAMkPx/X7iHleH9badIbubbaMOzoO6fb0UUHc8DJ1H
	 RU+izIIq43rzG4ibb/TFYfc+i0OSl5aKGshW2AyS+Rw9HLDk6SJkpq78GVUQph229N
	 AF+mGNer+u6d2y+da502zA7JMzT1pYyKkPEgCJ7pZkqHMJKvFYDOaa+aopMnAvo+pX
	 72YM0ZlQbibvQ==
From: Chuck Lever <cel@kernel.org>
Subject: [PATCH 0/7] xdrgen: Discard pass-through lines
Date: Mon, 30 Nov 2026 17:00:53 -0500
Message-Id: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMywrCMBBFf6XM2sE0BQn+irjIY5pEJJaZtBRK/
 91El+dyzzlAiDMJ3IcDmLYs+VMajJcBfLIlEubQGLTSt3GcFO6BIxVcrEhNvCJZM2lD3gSjoFk
 L05z3X/Hx/LOs7kW+9kx/OCuEjm3xqU+e3tcyS8BKUnOJcJ5f9/ejMpYAAAA=
X-Change-ID: 20261130-xdrgen-passthru-ea8328ec8d80
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=4840; i=cel@kernel.org;
 h=from:subject:message-id; bh=pJYpHIWx1paXL6WNK3a5/PywEIY2QSYLjd9OXQw5JtE=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDfIbB7vDYYeGeJgUdUO0ZQPPAS8FTCdX4NDhG
 b0O1X6XV5uJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw3yGwAKCRAzarMzb2Z/
 l5ldD/46Zohp13jnTf1qHpS0EsWUXXI2WTbhlbD1/Um6CGUcAYhugx/5vqgSeGNC5FKxGfmbF3w
 wU/8dE0LPpsDfPuBWlyymF6qm7LNBi2gapIPaVY9w9s1SdD0+PDOsjqQE5Gj6qe7GbjJ8vU1eck
 wni7yDU0VlTnF4WdadP+AdwqTxyMxsKkQfN4vMgfcC+8uuR0BhTSWeXiozYUoulnChd3v+Ob1j8
 B/x8aoCwQSek8IlOsjA0mCg0Ok6/pNd9LIqwo6XstYKIvCIA6Puv2ktewOf1wmHLXmB6oMzAIXw
 wWRFxxUywrCLM2wC5vTGxWAUz4BZ2MRdIPOLcqK3ujDcLN8UTIxtHTx1TzZjVUiWUvdkOwjKdWz
 4tuEokDK9pKerJyyrXu95dQdQtflMjqzirzXmkw0AkkGEfBdG0AJ3J9xQmcmyzTPpbTewio9UGy
 xyQXPOwp+JnrtQznGRl0XzXXKjMXWUTCEQMY9LOlwykgdlWBTQm24W+0hUwNuLVSEAP8WTNWZ1S
 M0tuaiG46f1FPOlY4k7Ic4uil0rie7dmWF+h9LjcZNzJqH+6hrixMFLd3yVVW/L6JBxijLxCbWd
 JdwX9cYepVGz734+Il/FoM6Jm/USLwix+Zs6gz4VW2jp3HbmHg5ImYeJP+6uqjHqpr1op9dC9HA
 8wM2n0d4euXBKUA==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The intent is to replace Documentation/sunrpc/xdr/nfs4_1.x over time
with a file closer to what the RFC publishes.

The NFSv4.1 XDR in RFC 5662 has five % lines inside struct and enum
bodies. xdrgen takes a % line only between definitions, so xdrgen
cannot currently parse the RFC's XDR.

Commit 6bc85baba4b0 ("xdrgen: Implement pass-through lines in
specifications") made xdrgen copy % text into the generated code, as
rpcgen does. But the %-passthrough lines that appear in RFC 5662
target only user space C output. The #include line is not valid
outside of Unix user space, for example, and is certainly not valid
if the desired output is Python or Rust. The use of %typedef in RFC
5662 is also problematic for similar reasons.

Thus there's no use in passing those lines through to xdrgen output.
After this series is applied, xdrgen discards whatever appears on a
%-passthrough line. A % line is no longer a production in xdrgen's
grammar. The lexer ignores % lines as it ignores C comments, so the
grammar's definitions now match RFC 4506 Section 6.3 except for
program and pragma definitions.

---
Chuck Lever (7):
      xdrgen: Emit a header guard that is a valid identifier
      xdrgen: Do not emit an empty enum of procedure numbers
      xdrgen: Reject inline struct, enum and union types
      xdrgen: Discard pass-through lines
      xdrgen: Document that xdrgen discards % lines
      xdrgen: Document where the grammar departs from RFC 4506
      xdrgen: Correct the grammar file name in the README

 fs/nfsd/nfs4xdr_gen.c                              |  13 ---
 include/linux/sunrpc/xdrgen/nfs4_1.h               |  13 ---
 tools/net/sunrpc/xdrgen/README                     |  50 ++++++++-
 tools/net/sunrpc/xdrgen/generators/__init__.py     |   3 +-
 tools/net/sunrpc/xdrgen/generators/header_top.py   |   2 +
 tools/net/sunrpc/xdrgen/generators/passthru.py     |  26 -----
 tools/net/sunrpc/xdrgen/generators/program.py      |   3 +
 tools/net/sunrpc/xdrgen/grammars/xdr.lark          |   4 +-
 tools/net/sunrpc/xdrgen/subcmds/definitions.py     |   5 +-
 tools/net/sunrpc/xdrgen/subcmds/source.py          |  21 +---
 .../templates/C/header_top/declaration/header.j2   |   2 +-
 .../xdrgen/templates/C/passthru/definition.j2      |   3 -
 .../sunrpc/xdrgen/templates/C/passthru/source.j2   |   3 -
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
 .../sunrpc/xdrgen/tests/passthru.declarations.out  |  20 ++++
 .../sunrpc/xdrgen/tests/passthru.definitions.out   |  49 +++++++++
 .../sunrpc/xdrgen/tests/passthru.source-client.out | 109 +++++++++++++++++++
 .../sunrpc/xdrgen/tests/passthru.source-server.out | 119 +++++++++++++++++++++
 tools/net/sunrpc/xdrgen/tests/passthru.x           |  35 ++++++
 tools/net/sunrpc/xdrgen/tests/run-tests.sh         |  97 +++++++++++++++++
 .../net/sunrpc/xdrgen/tests/test.declarations.out  |  16 +++
 tools/net/sunrpc/xdrgen/tests/test.definitions.out |  47 ++++++++
 .../net/sunrpc/xdrgen/tests/test.source-client.out | 112 +++++++++++++++++++
 .../net/sunrpc/xdrgen/tests/test.source-server.out | 108 +++++++++++++++++++
 tools/net/sunrpc/xdrgen/xdr_ast.py                 |  43 ++------
 48 files changed, 843 insertions(+), 123 deletions(-)
---
base-commit: 36fd4049e3c2bb901118e11be63bf7a7922bea8c
change-id: 20261130-xdrgen-passthru-ea8328ec8d80

Best regards,
--  
Chuck Lever <cel@kernel.org>

