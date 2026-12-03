Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796319069;
	b=e7SsohizFGujZpJ8YWC5eIYUkCKOMXFfYxiSTpjG0LD1mgSvr/myvzPMVSRzNP0xijzN
	 9ebmbPNiBq7BZnq95CxndMP47/nZA43JQ/kNH4AI0SPmeCQvo0Rho2a0i/SVDEiaDS69K
	 4q+ZHAhrWYTwAkJPvjsb9ue6yNKkDYB/Tg/lkotrEY2D/ql/1LoKMN7iIyHHEj7A8yCYv
	 BI1CncpSPgLxEfUmAAnYTeLxGZiiEjKgIDXbdWeR9yuXtdg73XUiha1v6QEAN1H7kKI74
	 nvI19a6c5eoQBv+GS1vs13ftAt54CjhS2oQzPCqq3v1xLOFBehqCdFNr5I0nzM7Fc5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796319069;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=hmWyPhXSdm0yF1BOy1baxh1x0ccZpFB59LXDz1vR/Yk=;
	b=gQFAJP5nWZKtTvKU6nIXAx5vRbTKwo5nkeOu+guMQ8jEJEIWJvQOu6kAW9K1xBemre5R
	 M5b3v+N6obuD7iOohZ6i9waLVrin05dOl3ulpDkIMlBRHn8srGV95d2IDt+rH2WSTEc6g
	 s33RzCqEVKZqnNabibbHK/2dgq/RbApNu5hOPkxKvIPa5JEqFV+QISx184MC5fTo9x1Y9
	 DgUwdci5nV5GzQ8HRuzkEUcXqNXl1xKNvAROIFNFcxxbC5gcFTEVF3sp+d0w5DFEVqCRf
	 mA6ySUN3uqDbaJMnUEP0lJd540bZqRR3467+NefRBm5zyXqzjgURB77pevqPtmqDl0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEugiXXk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A026B606A33B
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 17:31:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BEugiXXk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF59C1F000C1;
	Thu,  3 Dec 2026 17:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796319069;
	bh=hmWyPhXSdm0yF1BOy1baxh1x0ccZpFB59LXDz1vR/Yk=;
	h=From:Date:Subject:To:Cc;
	b=BEugiXXkBWYawAlhbTGIDmQEyYDNR0TI+RlpK3S8VBJbVrYggy1ruOEbo9WQNW8Kc
	 1cHEXxXXffslLO9U/+EL2hwmQP0/f7HG/8hmnrKeaF36olCbr6LmDDsDgUR2p4/liv
	 NIXODk0xfxClkV/9ZX6dz1eUj9PJ9vLn0CUYdt3bxenCYXVl4dmlYiNi4LzZyU8G+N
	 FNkb2m22wYvT8odr2PYpCh1PzUG6vz7VHNpeMfrW6/2SKdWGflzkyeS4rv8d6xkFlg
	 DhUTE4sV6Q/epEm+oD4L0SdjlQzzmAz3MXLcjJ7AMEdetr/0GDd7OacAGH34doGTFH
	 zjb7D6lEqgZCA==
From: Jeff Layton <jlayton@kernel.org>
Date: Thu, 03 Dec 2026 12:30:57 -0500
Subject: [PATCH] NFSD: parse fsloc and secinfo export options without
 CONFIG_NFSD_V4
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
Message-Id: <20261203-nfsd-nov4-export-parse-v1-1-f470e22a8cfb@kernel.org>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x3MMQqEMBBG4avI1A4kcU2xV1ksgvldp0nCzCKCe
 PcNll/x3kUGFRi9h4sUh5jU0uHHgdY9lS9YcjcFF6IPbuKyWeZSjxfjbFV/3JIaOGaX4BHinDz
 1uCk2OZ/xZ7nvPx2aqKdoAAAA
X-Change-ID: 20261203-nfsd-nov4-export-parse-6d0ae1e265a1
To: Chuck Lever <cel@kernel.org>, NeilBrown <neil@brown.name>, 
 Olga Kornievskaia <okorniev@redhat.com>, Dai Ngo <Dai.Ngo@oracle.com>, 
 Tom Talpey <tom@talpey.com>
Cc: Marius Dinu <m95d@psihoexpert.ro>, linux-nfs@vger.kernel.org, 
 Jeff Layton <jlayton@kernel.org>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=1822; i=jlayton@kernel.org;
 h=from:subject:message-id; bh=sQkOX2tFUQ2hGL7ezerBOCYZj28LFYb36WA2E726SjY=;
 b=owEBbQKS/ZANAwAKAQAOaEEZVoIVAcsmYgBrEadXvjnW1zoGjiHX78V+frGKKaoYFuA+aVb6c
 /3dtliVYt2JAjMEAAEKAB0WIQRLwNeyRHGyoYTq9dMADmhBGVaCFQUCaxGnVwAKCRAADmhBGVaC
 FTPFD/9wHHlCHsTOAQ2XqZk6b/2pyRTbn4Fh8jgKkhbHK5XJoQRNTLNHUpgrW2k7rhb+3x6nhhi
 B9Ty8albS0xEud5JQamY+DPo0D+CkDkrO4Topbj+5MCt42EOQnYQIOfVisZEO3zu+T8Venuwx41
 SIj9eJRUwZC4xtVVmSkjSy1swRfg69IxGr6st+f7vlntb5Uyb2dHoLZG0Kf/SPl52zy4p3NKYVO
 +Ox4XMvZ17Gi4cpnRpHwVkbo/jkQLlvR5xC3gNcI9/eIm1C1QrSSFYw2A7SPVACEeqxYc9uUknl
 /YLctbr4NzXm7QOH0V6k1GgyZ1qeFvL19PubIhpET1ml8wcRPz6BV+VLzc5BzpjYn6JE5UOQEfH
 oWPtfZV8a7hxQTGgLj/8wLKd/BYn0u7rb9KWO9izKwcIS+/TEWrwXKrdNiKU/eB0UoYT26nFIRm
 8EWDkEUKCLk70VwmxZtz5YP5M6XKCft+63XL9K9MdRrGRZ7ldNd+v0ZLDCkZfk35dSXpoC00exB
 LfAUIfmrHaqqOEb9ok+FqVBz8yEj2Lw3cRmK8pbTdGwWDoxVKm0I40ZcMf026H7oc0jIJfD2vq5
 DhUvYeIZa0KnM+XeOZYUCuxwTQ+N7DMHteskoVXieQ0o2+I7sviGb5OKTQcW19xBu0XDOs+cMQY
 S0rxobQx6uXsoGQ==
X-Developer-Key: i=jlayton@kernel.org; a=openpgp;
 fpr=4BC0D7B24471B2A184EAF5D3000E684119568215

When CONFIG_NFSD_V4 is disabled, fsloc_parse() and secinfo_parse() are
stubs that don't consume their arguments. mountd sends secinfo before
uuid, so the parser stops at the secinfo list and the export never gets
a uuid. nfsd then falls back to a dev-based fsid that mountd can't match
on btrfs, and NFSv3 mounts fail with ESTALE.

Nothing in these parsers depends on NFSv4, so remove the stubs. Note
that this means sec= options are now enforced on NFSv3-only servers.

Reported-by: Marius Dinu <m95d@psihoexpert.ro>
Closes: https://bugzilla.kernel.org/show_bug.cgi?id=221788
Fixes: e677bfe4d451 ("knfsd: nfsd4: parse secinfo information in exports downcall")
Signed-off-by: Jeff Layton <jlayton@kernel.org>
---
 fs/nfsd/export.c | 9 ---------
 1 file changed, 9 deletions(-)

diff --git a/fs/nfsd/export.c b/fs/nfsd/export.c
index 589422bd4e2e..d085d0bd0d3e 100644
--- a/fs/nfsd/export.c
+++ b/fs/nfsd/export.c
@@ -1332,8 +1332,6 @@ static int check_export(const struct path *path, int *flags, unsigned char *uuid
 	return 0;
 }
 
-#ifdef CONFIG_NFSD_V4
-
 static int
 fsloc_parse(char **mesg, char *buf, struct nfsd4_fs_locations *fsloc)
 {
@@ -1428,13 +1426,6 @@ static int secinfo_parse(char **mesg, char *buf, struct svc_export *exp)
 	return 0;
 }
 
-#else /* CONFIG_NFSD_V4 */
-static inline int
-fsloc_parse(char **mesg, char *buf, struct nfsd4_fs_locations *fsloc){return 0;}
-static inline int
-secinfo_parse(char **mesg, char *buf, struct svc_export *exp) { return 0; }
-#endif
-
 static int xprtsec_parse(char **mesg, char *buf, struct svc_export *exp)
 {
 	unsigned int i, mode, listsize;

---
base-commit: 830c1154afdf4cb6e264ce60778abde4af0861fb
change-id: 20261203-nfsd-nov4-export-parse-6d0ae1e265a1

Best regards,
-- 
Jeff Layton <jlayton@kernel.org>

