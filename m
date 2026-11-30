Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076075;
	b=KXrLKBQjJVZsYTfWwsMCHXYF9cVKS3JPwMvVMp92u+NRB8RvzYW8cBzH2UD5dcV/6F8j
	 8yzvOh2WbQOibXFvap74SDRwuh96sX6UgVxaFSqcogdGb02rGIErf8IjWHXaB9kt+OT9J
	 rAXMGpyF5bb5+W+DvombPTFgeGpy2ke/kQXCt+DRX+1E1K1UOqGpK6EJWCqEHKJPYD3xc
	 ft8f8Vj+hM13NVwiPXHzdJJKCAk5cPhCSfasAew7k5ATSQcQuixWoQHqjAEJbAKxGOQT/
	 Dqm0DqVFhPfqQLUHSQx0jqxR9iqZFE+gKU5llYk8Fv29WaXjCJqS2z6VujLZ93hNjLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076075;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=28+xNnmKvLSDI9akY+Xz6WhpDjlRLfSF37rbnz7Tgkg=;
	b=bcSxvBSsY2udkv38lOx2y7sr3XE5xuWdFNsOY8LpOCoc9WaREDLib2f+B+5huzNfVRGG
	 AOWVhaNumk3WLMgMY4AxqSDnelwINlkSWTcBxwGlwXhsmJQqPUWY6uTABdTeCYo9t4GqZ
	 WrsCwd29galG0d2WMe7ncKwZEERBozCxuPyrJYnQag/hVsSO2/JQt9m7GjtBTuzwgm7qQ
	 aMSMmTSA4GbxvwiJf3vM5+QQ6heJq45ECdZROVCNdwKEgLWf26PsnQUtIeCDiIJ0pHDuh
	 KgU3KagaVd4d+kCRkNzRxO39Cd2aHT9gi3nFvVxsTJGhHiR04gDmuVdZxGf+MjKl+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0rnUe+K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8A9C606A31A
	for <linux-nfs@vger.kernel.org>; Mon, 30 Nov 2026 22:01:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Z0rnUe+K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F06CC1F00931;
	Mon, 30 Nov 2026 22:01:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076075;
	bh=28+xNnmKvLSDI9akY+Xz6WhpDjlRLfSF37rbnz7Tgkg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=Z0rnUe+KWTkEOEOzVDgu5isJRrIuS7jfatXwUBKpVO684e6UZDaj+5OKJy2NjUzyQ
	 o/2IjaDRyyHwRN22IXddFwHo9bqO+V0+h+eJ70gCtl8U2OtmhPQpZZm+73aII1gIO+
	 yCHAYtkvqizArPHY8ng5+SmAeDtH2VwufXpjihEwHEYhfSZMBSZ1vUpriC6RSHWy76
	 VRRaHj9KMPMfFmpevHgglLDpZbLWWo54xoY1hBXXHXKvE/goy5DFWVlFUyiaS6Q/V+
	 hkePRB+fdPNwOabh7Qc3zt6sCgvatEr5Er54l8Buv8mrzKhijRsuG1gzTm6bhEOmpP
	 10p14Osp2lVxQ==
From: Chuck Lever <cel@kernel.org>
Date: Mon, 30 Nov 2026 17:01:00 -0500
Subject: [PATCH 7/7] xdrgen: Correct the grammar file name in the README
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
Message-Id: <20261130-xdrgen-passthru-v1-7-eb16e76fd3ee@kernel.org>
References: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
In-Reply-To: <20261130-xdrgen-passthru-v1-0-eb16e76fd3ee@kernel.org>
To: Jeff Layton <jlayton@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org, Chuck Lever <cel@kernel.org>
X-Mailer: b4 0.17-dev-9c833
X-Developer-Signature: v=1; a=openpgp-sha256; l=1324; i=cel@kernel.org;
 h=from:subject:message-id; bh=QQtBgOm13tqdpz7s0bv1bqFBJN2Xe6Qn7M4ht7HcrTY=;
 b=owEBbQKS/ZANAwAKATNqszNvZn+XAcsmYgBrDfIiyb1rlBTd7VwfGxUKlq8GK74vWiuEkgGzx
 njeVvNvevyJAjMEAAEKAB0WIQQosuWwEobfJDzyPv4zarMzb2Z/lwUCaw3yIgAKCRAzarMzb2Z/
 l0QYD/9JjF8VQTQ/6KsmoZNx9SvB8qBms4Uao7Df09MGctXz9GDI8JbQWuHPV4Hh/GKncSnG30T
 p1cFH3dRudPAUjv0UZ3qWHXG5A3SjpI6J4DTURVvoA6FHpvmbZEvkEMhZYNDQ51sZqk6VNH6MEy
 8MvtJTQgRZB/WNomJuP4jLFhFvMWUkwhvQIZCQosGcGcjnDgv5kxeEAiuhlQB+uFvE0Fhcskq+6
 i9YeqzKBeNvYlFsgtrM89DASG2W9xbKjyjOhiRrQ+6KBXwOUKJe0syeG4nYvVp2qPO2fhvkNDDW
 lA0jDRDG0jrrcFqpZ6zTUDTzdbyQoIhKJR8xAemAdiCwOChLoD4ux3ZRjTZMOyY6Uf8aNctZIhf
 rTAYJQAofp4SHU0havqa4DADawhBWOjvkd5neNhU2tlDxkKb3VN+umf3uNnpoQ9oEVjy+LIscBo
 8DOxU0atb8bOtf4vI+L/j1fAKUzx5Yf5kSUVCEwDNPF+gIkyn2EYugptFf0CDaOB8ocVakU/31d
 FpTOO4p02tLdrDTGIj6eifQ7NwuUiHebGp5rmgR307zij4JTbTLXN/WqCB489nll158NbkR70HP
 D43Mqn1q476b3LXUFoQ33JLHwfTVZsFUG1Zp2fFoPkfpigM+1pTuGw+EGoHS90aWD/LfdcWdpb7
 2CA513w9toiYr0A==
X-Developer-Key: i=cel@kernel.org; a=openpgp;
 fpr=28B2E5B01286DF243CF23EFE336AB3336F667F97

The README locates the grammar in a file named xdr.ebnf in the
top-level xdrgen directory. Commit 4b132aacb076 ("tools: Add xdrgen")
added the grammar as grammars/xdr.lark, and xdrgen has never had an
xdr.ebnf.

Name the file and its directory as they are in the tree.

Signed-off-by: Chuck Lever <cel@kernel.org>
---
 tools/net/sunrpc/xdrgen/README | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/tools/net/sunrpc/xdrgen/README b/tools/net/sunrpc/xdrgen/README
index 205a96c0216f..7326bc976ba7 100644
--- a/tools/net/sunrpc/xdrgen/README
+++ b/tools/net/sunrpc/xdrgen/README
@@ -114,9 +114,9 @@ RFC 4506 Section 6 contains a BNF grammar of the XDR specification
 language. The grammar has been adapted for use by the Python Lark
 module.
 
-The xdr.ebnf file in this directory contains the grammar used to
-parse XDR specifications. xdrgen configures Lark using the grammar
-in xdr.ebnf. Lark parses the target XDR specification using this
+The xdr.lark file in the grammars/ directory contains the grammar used
+to parse XDR specifications. xdrgen configures Lark using the grammar
+in xdr.lark. Lark parses the target XDR specification using this
 grammar, creating a parse tree.
 
 xdrgen then transforms the parse tree into an abstract syntax tree.

-- 
2.56.0

