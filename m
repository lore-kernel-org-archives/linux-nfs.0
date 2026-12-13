Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797171204;
	b=OMQverXCG8dwYJYHKBJGPNAah8LGIP6OmRukt0GldK6LD4K1QFf7v3gIOMswHiugewqv
	 wgN9Z5tDAZPENQ02PBF26/S2RXI9dTmplLLg0GoiAbb/noe3OYQePozJ5YA2Fq+R1nemL
	 eUu30IxsdVtXy0laQwzz/Vrn7/v2gFq04FPdbt1Z0pJtUgifJwJhPEvUuukfKfaU5BuHK
	 bMgOnDKLAPJ6qOPeWPCzLBNknBNfbW9/mJ6gPGnWUDuEjyE1IrB1IUFScbm5dWipH2j/A
	 X7be5ATF81Gp2dTBJxQpO2Sk8l0FgbpJ1/J1Ez19tor7JPulBzvlpitl+Oef5ZaWSMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797171204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KjF/iYjGVbYZXLJBYdLW1nJ7+luXB6Da5YZv/h6m1NE=;
	b=2tvVfgiG7m0UNzi2uCBn3bSmQbXW9oSk0M3gqmqP+p8vrLnPAR098T7xbRDRx6vmNlyN
	 9YFXV/4/8EEYRdb8EQZ236+yA8GsAj6GqrdpTKR3QKZM+mQAKhQAlIm/sjc3PwCg8LZE7
	 hTfOy1eobCfTJX2sOdio1cGlh2OL/o0jWNFj9nhGfyMxcuMwPF6kISv6qW/HFO29uRtgY
	 65lModoZQoNjtpJeHIKwkg5/Y1vwlaaRYlTahO31s2HxVMkPUkMNpHjMzMvJaleaK4RUF
	 g3PmXF9l4qG/3D/9EZs5HkuWBZ1ds1+vYMTQBRFQE12MzSqocvfwRN0vklDRqbPRlrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lcniYZWK;
	arc=none smtp.remote-ip=209.85.219.46
Received: from mail-qv1-f46.google.com (mail-qv1-f46.google.com [209.85.219.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 133EA606A327
	for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 14:13:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 133EA606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=lcniYZWK
Received: by mail-qv1-f46.google.com with SMTP id 6a1803df08f44-921d2f3d65dso26174816d6.2
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 06:13:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1797171203; x=1797776003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KjF/iYjGVbYZXLJBYdLW1nJ7+luXB6Da5YZv/h6m1NE=;
        b=lcniYZWKAh0k17qAUxaqYPzXG8bjTBjrXlJWrdm7JuPWg3jwL/HmztnG9hr2cyhvlA
         r4XDAb34+lgpFSjLT5YqfyRB8F7Nc6II0APifVWkUEIWdRdpYid4XB1yQ36+z940A4c7
         pkqfNHpjyR0eNUTNgNo+q996pTMMvX267rvXqebBtzgRR6K+tPyDxqHq3fFkd3b8/Mm6
         Xk3CSGCU+nC7Vb84ZSlEywWxhKcrDtRLZMB8EU84PVvmT1iAkvTP4bI9t/H4ATjjhD7X
         aZwB1b8l4XYVYlgGVPpRwnBlKHJ6mD8gmWi8oVRtVntdks8k3vLsSYoljeLP4XPoO4kd
         wdOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797171203; x=1797776003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KjF/iYjGVbYZXLJBYdLW1nJ7+luXB6Da5YZv/h6m1NE=;
        b=DCu7JzJ2M+mmGfONqxdTjxf5JTow58GtPOxRvGK8BJoBPx0A+26Q3CbTNJO9v39Ox+
         QO6mT6ls5kT9do2sIjJ6NeXBhbfDEIuQRlaMb0Bhyi6foWDiTDeMav5G67L2f2xfxcaW
         IXLDZJLve6JqZ4BXo2SsKYBgJowcQfXHgwrMSsFFC245+d5lOQ9iq/imNsKwT+O553gH
         MVpJi7YpIVREpodycFdQ4ttp8w/bvtLjs7v0S07JTCSXq5EwzuuTrKGZrR03QP7+EXUb
         YQTpk7C7b3NW0ZYpt67Bq2EO+Wy8FDzzZTRjsgylcjQLzFP9MByZFDkqYXmR4UJqk2Lj
         HEFA==
X-Forwarded-Encrypted: i=1; AL+hErGwzi878BR1XmdMr66uXoW/BlmgUituKkA8xm0uKljGfHsDYnGBkTSXjFcxQJLJAzp2PGyj3ISCW6s=@vger.kernel.org
X-Gm-Message-State: AB4q+uHSB08uNLz2HaSf7V4HamugZ+H4veo1A8Y/ZGl6buNy66VBsrtK
	WHV6bINYf3WD/Vetcy/da4otgHzDdVfT++mJMVtPMsWo4R/A7e50NT9iY3s4QCZdTDg=
X-Gm-Gg: AZFdTZehXaBcMh2R2wr/XDtBT13O/JvJenU5AIej1yA3e8P/CkFgpIWTFb9bNClDP/e
	5OCr/IeOdPjYPsgqQivl9po+qB2Z0qs2mGAB5di9cQCYM1Wr7dTK0RSfbuz5gV5pszhOTH6E8tB
	Fie9zCVNA86aTauTb4+aZjRqS7gZdqlBEGqPSq3tD1FLLGdYP+vLke2rTtxKRjFPZRegmVdW2Gn
	q8y+R/a73QgYhwXi4/Rh6uDp9XaJj2HWduK1DkT34pBWGJDHJhJ0/Nz8+2q6p+9wUuqqfRM4B5r
	W7nppOgja0y9eC8YAly4oNiJECRvh+AW+XXnruy2SNaVCFseEtxjSp1cj0orahE618sD5aEAnI0
	vjX+dVzFWN3/NqMIbnApmDpOA5v8OQzb9yRCQ6VTyFNWPumuF1lBUgM2Abqfn8NquF2EwJSBKvs
	h8ffVf4JySXoHYJZ40QNiU/K9NtBmNNm/m36TcDEoYXQBf993IEKDnIFkmiRjnwHVmmH/ekK7Gw
	6rIFhuNRThqma2Qb1xCNr+Gvspcl6p08hLouTLncuaXMokBtOpt9zYmC1XGHlGoO81Dj7pjoHrR
	bjDZR6OBBuvYBfLj1m2OIrvJ0mDJ3gxR4a7+jqtOThbkYdhYhAIE447yqtqc4szsWpRM8AM0jiD
	Qw5cr14vzp5NL/0/1S5wUZQM=
X-Received: by 2002:a05:6214:2a4c:b0:923:e24f:44de with SMTP id 6a1803df08f44-923fc1b7cb6mr70970926d6.31.1797171202877;
        Sun, 13 Dec 2026 06:13:22 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:296d:bead:b9ad:301b])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92407c20773sm14203616d6.24.2026.12.13.06.13.21
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 13 Dec 2026 06:13:22 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>,
	linux-nfs@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Subject: [PATCH nfsd-next] SUNRPC: Consume the integrity header on deferred GSS Calls
Date: Sun, 13 Dec 2026 09:13:21 -0500
Message-ID: <20261213141321.97279-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

From: Andrew Stellman <astellman@stellman-greene.com>

Commit 2192a56b0686 ("SUNRPC: Copy the deferred RPC Call from the head
buffer") changed deferred RPC Calls to replay from the beginning of the
Call. When svcauth_gss_unwrap_integ() returns early on replay, it leaves
the integrity length and sequence number undecoded, so the NFS argument
decoder starts at the length word. Decode both words on replay and fail
the Call if the sequence number doesn't match.

The issue was found by Claude Opus 5.5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex); I wrote this changelog.

Fixes: 4c190e2f913f ("sunrpc: trim off trailing checksum before returning decrypted or integrity authenticated buffer")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
Tested on nfsd-next 73e7992fe523, deferred krb5i ACCESS: decoder at
offset 92 before the fix, 100 after (test-only trace).

A reproducer is available on request.

 net/sunrpc/auth_gss/svcauth_gss.c | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/net/sunrpc/auth_gss/svcauth_gss.c b/net/sunrpc/auth_gss/svcauth_gss.c
index aa4fff803843..691115feee03 100644
--- a/net/sunrpc/auth_gss/svcauth_gss.c
+++ b/net/sunrpc/auth_gss/svcauth_gss.c
@@ -872,12 +872,16 @@ svcauth_gss_unwrap_integ(struct svc_rqst *rqstp, u32 seq, struct gss_ctx *ctx)
 	struct xdr_buf databody_integ;
 	struct xdr_netobj checksum;
 
-	/* Did we already verify the signature on the original pass through? */
-	if (rqstp->rq_deferred)
-		return 0;
-
 	if (xdr_stream_decode_u32(xdr, &len) < 0)
 		goto unwrap_failed;
+	if (rqstp->rq_deferred) {
+		/* The original pass verified and trimmed the checksum. */
+		if (xdr_stream_decode_u32(xdr, &seq_num) < 0)
+			goto unwrap_failed;
+		if (seq_num != seq)
+			goto bad_seqno;
+		return 0;
+	}
 	if (len & 3)
 		goto unwrap_failed;
 	offset = xdr_stream_pos(xdr);
-- 
2.53.0

