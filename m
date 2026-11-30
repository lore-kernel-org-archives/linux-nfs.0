Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076069;
	b=N8C46kSJEbC7caE9iH7jr2jKR5MfHT1MHBc/Q6braF9PRjYYOKzgGV0xw31nZXr/WGiD
	 bTwSNL3LemsAdKw7++4G6C1p8PRbY++F7RsY6Vhaci7H1aRztA1SXCoF5WCmuR6lY/Atr
	 0GXp+ukURVJSPoDEwYt750WES3HewO+G85pCYNeDnph+820fMw/Gm8hXZIuB76doawLuM
	 o2b6pbEO1VqkzUGcHXfhmWv2VHbKWHdTc/tAOVUCtSf+yssEqV4vY4oSIfmCbttCtZ2uw
	 aBCFBIIMeyp2vExbY3cWDaJYug2Nc3PZ4WOdvK3pHTQshJ9hiWFM74XyiUNfwqiIISw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076069;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=slGKMFfmfpmyfUTfDBTBbTYBDKH3eGJnKhkiq2Do2IE=;
	b=LUqtJzXcV4Bu6OI8QTTuJr6RHE2eWoKBausz2CTnGset/MJWL7M/n408cXAoHebFO0Wc
	 GtLC/lcDVGmuNqRGMpcVDtm0qcdqYTArdgch91tgzAGL1q79e7jwojdbQh/f1MxXX0ceX
	 meW4/2zXCzo18VcbawOCcKJN198gHrJswTsv1GLxqg3pFJ9nplTi7r2Wt8YLVybmlVH1Q
	 M/VP0oLlTmlYRQwYhLz441ZiVvwq8fjax6KLKFTp0WbNq1wkK3qBGZEHdFziC/F9zmIgK
	 WiqbsVsGmijQKulLW49rN62TqEfx4p4B8g3hCcZadB4nvUlhAGlntwEHaLzQhkN8SXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjjALg5Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E196606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:01:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjjALg5Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 25FFA1F0089A;
	Mon, 30 Nov 2026 22:01:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076068;
	bh=slGKMFfmfpmyfUTfDBTBbTYBDKH3eGJnKhkiq2Do2IE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=BjjALg5Y3BmNK5RFNy+nrpB2aIEd2hmBcRIo6lTk8AjXodwKNfcBszGslw0/3nmWH
	 moqpgayZVGhi3Q5zLKqiG4qJjD0/w8y4zBX1h8DgJLvGGNE5mt0T6/WmvB+1uDqXgU
	 19autq8jfCS1BCfP6Xphum20spCntv7LILenzoK/NUQqM4QsJosvgLHOEnAGpyw5jb
	 WG8LDrtdamdRzT+ea+7+JrspyZcXB02sw6ZIE7hEldw1z1RqZeYI8hx2zwZrJorPN4
	 WDyHgA8XZsgQhNXxNlCyKkz7HG35y+58eh1GFshY4AAx98WNMBKYAAp1t1g5vYzc5L
	 XBAfd0K6lo3vw==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 17:00:54 -0500
Subject: [PATCH 1/7] xdrgen: Emit a header guard that is a valid identifier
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
Message-Id: <20261130-xdrgen-passthru-v1-1-eb16e76fd3ee@kernel.org>
References: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
In-Reply-To: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=2852; i=cel@kernel.org;
 h=from:subject:message-id; bh=whnDv0qJ9KfocfD5AbC2R0eePHBu6E9+1N/fOByxnzQ=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDfIiMR9FmcSO+rw/0AeW58+xO7OZxv38N39DH
 nA193C7oeKJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw3yIgAKCRAzarMzb2Z/
 lw34D/90giWL7SjHnemARyCf8h3eUIC9EvzYMm6Kn1hErFulLbKWFt8JRNPDa3yTHrDRmYCFUNG
 5X/sDXmOmv0YDjVstO9nzWgiSf62jzC2u0//djTW6tGNnqBE04drncxhS2+eXx7RTEzqLeYKC30
 pFSnG+l+Y2F/V4VGOkVw/paYAILG/yQ+KZ4zTs7fEb0NKw11ZPf3R6WaaJdHCrnQRyuMW6JGVya
 kf1e+67BGd6IEFF9SHDtLolcMrrCylnzsshdK4aMFR497X4HzmZpvl4G9CBfvr2Q4+1j9VwQGBg
 5UrpIghVEuA3H1KXPjyFprnByfDstxDCME9M7A9MVr0YGq8P5ikC3Y/CQKJ1OfJep5D00fNwplv
 u0xbtF3CtxP0lI7azDq/lxAg8BMdEYkeCSMdpUb+2pCfVcK9FFPDJopO4cBL4BUYQetWqytayOr
 xGITY7cGR2JnivBl3GbVpgmBsrowY2LpKiU71kGroEyHNYG/zqFJwwn3/UjL04tLQAp7BT9M2Av
 CDXxYvuFOdNgckzwBALaGrpRqtbYK0xcGEbgp/2IWmkjAQfhaFN74g8BwQ7uIQNcJD5ISWogqRx
 UeXmPXj5DspMBzGlF5NfBw/c3y3/tP0NmhwgYPO5g5qjGBIV32Xnzb+/vI/hYCcP7u4mTn7O2Do
 qs+3N6lsJLhkxww==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The guard macro in a generated header is the stem of the .x file
name in upper case. A file name that contains a hyphen or a period,
such as nfs4-1.x, produces "#ifndef _LINUX_XDRGEN_NFS4-1_DEF_H",
which does not compile.

Replace each character that cannot appear in a C identifier with an
underscore.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 tools/net/sunrpc/xdrgen/generators/__init__.py                       | 3 ++-
 tools/net/sunrpc/xdrgen/generators/header_top.py                     | 2 ++
 tools/net/sunrpc/xdrgen/templates/C/header_top/declaration/header.j2 | 2 +-
 3 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/net/sunrpc/xdrgen/generators/__init__.py b/tools/net/sunrpc/xdrgen/generators/__init__.py
index 5c3a4a47ded8..2bef364e3f38 100644
--- a/tools/net/sunrpc/xdrgen/generators/__init__.py
+++ b/tools/net/sunrpc/xdrgen/generators/__init__.py
@@ -2,6 +2,7 @@
 
 """Define a base code generator class"""
 
+import re
 from pathlib import Path
 from jinja2 import Environment, FileSystemLoader, Template
 
@@ -52,7 +53,7 @@ def find_xdr_program_name(root: Specification) -> str:
 
 def header_guard_infix(filename: str) -> str:
     """Extract the header guard infix from the specification filename"""
-    return Path(filename).stem.upper()
+    return re.sub(r"\W", "_", Path(filename).stem).upper()
 
 
 def kernel_c_type(spec: _XdrTypeSpecifier) -> str:
diff --git a/tools/net/sunrpc/xdrgen/generators/header_top.py b/tools/net/sunrpc/xdrgen/generators/header_top.py
index c6bc21c71f19..a4b668412f86 100644
--- a/tools/net/sunrpc/xdrgen/generators/header_top.py
+++ b/tools/net/sunrpc/xdrgen/generators/header_top.py
@@ -5,6 +5,7 @@
 
 import os.path
 import time
+from pathlib import Path
 
 from generators import Boilerplate, header_guard_infix
 from generators import create_jinja2_environment, get_jinja2_template
@@ -25,6 +26,7 @@ class XdrHeaderTopGenerator(Boilerplate):
         print(
             template.render(
                 infix=header_guard_infix(filename),
+                header=Path(filename).stem.lower(),
                 filename=filename,
                 mtime=time.ctime(os.path.getmtime(filename)),
             )
diff --git a/tools/net/sunrpc/xdrgen/templates/C/header_top/declaration/header.j2 b/tools/net/sunrpc/xdrgen/templates/C/header_top/declaration/header.j2
index ebb4e1d32f85..5d442dbd6d3b 100644
--- a/tools/net/sunrpc/xdrgen/templates/C/header_top/declaration/header.j2
+++ b/tools/net/sunrpc/xdrgen/templates/C/header_top/declaration/header.j2
@@ -11,4 +11,4 @@
 #include <linux/sunrpc/xdr.h>
 #include <linux/sunrpc/xdrgen/_defs.h>
 #include <linux/sunrpc/xdrgen/_builtins.h>
-#include <linux/sunrpc/xdrgen/{{ infix.lower() }}.h>
+#include <linux/sunrpc/xdrgen/{{ header }}.h>

-- 
2.56.0

