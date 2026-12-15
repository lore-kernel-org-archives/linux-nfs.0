Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.209.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327263;
	b=OOeGEeQK4BLf5dN2W19WzqcuDyOtGwZatmv6haYqjeFp9uUG/oLVDZhOOzY8VWryHw0M
	 o0SXOiy65OtIWK/GbnZ1Q7Tzi2/Ju4GyJgjxaSmZDiu2896uA1ALswx75Dy584UcrIG+h
	 qdP4fcdiNRpJDR5fk29hXocVpnHHlA66gsClA0EQtCHNQVVprXfOg0PbZwnUj2Px3592j
	 HtFMgZUi0NMj2niEFNqzL2l4Hzb4izCiFp8ojRT/l9UDPB1gKQME5ToZg72OjW3z9ZjTS
	 MyUdord2jfdzQZ6gdGiNyK4j4VF7JhtoOP1hUZEtrHwpL5j1Qji0Ogq1f5gg6msW0pQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327263;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-Virus-Status;
	bh=RhiygmBa2Po25fd1S8PF5t8e6nhoTPpJ90+EF7cZfOY=;
	b=19MPll2Ixh35psqg7b83WZx6hYLNQeOf07J2ETNQ01WWFbdtCn4rrBsU4kfA/gLU1jOq
	 F4TAQp9kAl4HHOP0irPwimz2FCQGUBR9AIVIjiZ8l6oJPvDMyDl3UCwo5v4NhQIzv0Yol
	 LnTln+8cA8MhoSvNQVxRF+jhgW0gFGw1AuJQ+JX+gW5el6aeSYvUXp22gwA5bRNy2Dtuu
	 UIKyOR3Y2El3JRYqSkiMcvzLGGnMEvOy/HCuHE5ghWuwdQ7wjnM9L6xgyMbnaasWwlOm8
	 uyKK1sRe8kn0ZHMnJsSMVZnhflHnFmukpxwsdnCfERWBiZpfpGo7lceidzVSvOdlaHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=emlix.com;
	spf=pass smtp.mailfrom=emlix.com;
	dkim=pass header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=Ma73vl3z;
	arc=none smtp.remote-ip=178.63.209.131
Received: from mx1.emlix.com (mx1.emlix.com [178.63.209.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A230606A31D
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 09:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A230606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=emlix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emlix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=Ma73vl3z
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emlix.com;
	s=20250930; t=1797327226;
	bh=RhiygmBa2Po25fd1S8PF5t8e6nhoTPpJ90+EF7cZfOY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=Ma73vl3z39ZiHSDWGHxxsXPwZ3z2FnvHm7Am3BoBtwzLvNvSUeo4ZReS6VwyiQfYN
	 9a8EUcgjxIsl9p61G42esxpGcjc0LmgttxqpOLCT8EPmaGSlBJEpSNPjS+IF4Suqvy
	 bmpwUarcSQWiiY6fNxWqdUbiD9m3m0Fg/kbVUgmQxmoB1kj6olSQ3vQZq2dzTE8e8G
	 p5cjdFog0ey/y+kHBqwGzUvjFzrNBJgTpdfGuiIkz50m+Si/SuzcTOEYSsFuPOlEKr
	 JRFdZ5dbXixz0/LThrRk+QRcZoiAtkBmY1Jprjq+Q60+cFrimuxnEXIiBy3FLpH1qm
	 aSaKXC/l6b9zQ==
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
	(using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.emlix.com (Postfix) with ESMTPS id EB2585FC82;
	Tue, 15 Dec 2026 10:33:46 +0100 (CET)
From: Andreas Fried <afried@emlix.com>
Date: Tue, 15 Dec 2026 10:33:19 +0100
Subject: [PATCH nfs-utils 4/5] cacheio: Add and use qword function for
 time_t values.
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
Message-Id: <20261215-2k38-on-32-bit-v1-4-5291812d18d2@emlix.com>
References: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
In-Reply-To: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org, Andreas Fried <afried@emlix.com>
X-Mailer: b4 0.16.0
X-Virus-Scanned: clamav-milter 1.4.6 at mx1.emlix.com
X-Virus-Status: Clean

The procfs interface uses qword_adduint to communicate timestamps to the
kernel. Although this will only overflow in 2106 rather than 2038, we
might as well move to 64 bit while at it. The kernel supports 64 bit
timestamps on this interface since commit f559935e7ce4e5 ("nfs: use
time64_t internally") in 2017.

Add a new qword function qword_addtime() and use it for timestamps in
the procfs interface. Cast the time_t value to int64_t in order to
consolidate possible differences between libc implementations.

Signed-off-by: Andreas Fried <afried@emlix.com>
---
 support/export/cache.c   | 10 +++++-----
 support/include/nfslib.h |  1 +
 support/nfs/cacheio.c    | 11 +++++++++++
 3 files changed, 17 insertions(+), 5 deletions(-)

diff --git a/support/export/cache.c b/support/export/cache.c
index cc327452..af97e925 100644
--- a/support/export/cache.c
+++ b/support/export/cache.c
@@ -172,7 +172,7 @@ static void auth_unix_ip(int f)
 	bp = buf; blen = sizeof(buf);
 	qword_add(&bp, &blen, "nfsd");
 	qword_add(&bp, &blen, ipaddr);
-	qword_adduint(&bp, &blen, time(0) + default_ttl);
+	qword_addtime(&bp, &blen, time(0) + default_ttl);
 	if (use_ipaddr && client) {
 		memmove(ipaddr + 1, ipaddr, strlen(ipaddr) + 1);
 		ipaddr[0] = '$';
@@ -269,7 +269,7 @@ static void auth_unix_gid(int f)
 
 	bp = buf; blen = sizeof(buf);
 	qword_adduint(&bp, &blen, uid);
-	qword_adduint(&bp, &blen, time(0) + ttl);
+	qword_addtime(&bp, &blen, time(0) + ttl);
 	if (rv >= 0) {
 		qword_adduint(&bp, &blen, ngroups);
 		for (i=0; i<ngroups; i++)
@@ -3366,7 +3366,7 @@ static int dump_to_cache(int f, char *buf, int blen, char *domain,
 		if (export_attrs_build(&ea, path, exp) < 0)
 			return -1;
 
-		qword_adduint(&bp, &blen, now + exp->e_ttl);
+		qword_addtime(&bp, &blen, now + exp->e_ttl);
 		qword_addint(&bp, &blen, ea.flags);
 		qword_addint(&bp, &blen, exp->e_anonuid);
 		qword_addint(&bp, &blen, exp->e_anongid);
@@ -3383,7 +3383,7 @@ static int dump_to_cache(int f, char *buf, int blen, char *domain,
 		xlog(D_AUTH, "granted access to %s for %s",
 		     path, *domain == '$' ? domain+1 : domain);
 	} else {
-		qword_adduint(&bp, &blen, now + ttl);
+		qword_addtime(&bp, &blen, now + ttl);
 		xlog(D_AUTH, "denied access to %s for %s",
 		     path, *domain == '$' ? domain+1 : domain);
 	}
@@ -4282,7 +4282,7 @@ int cache_export(nfs_export *exp, char *path)
 	bp = buf, blen = sizeof(buf);
 	qword_add(&bp, &blen, "nfsd");
 	qword_add(&bp, &blen, addr);
-	qword_adduint(&bp, &blen, time(0) + exp->m_export.e_ttl);
+	qword_addtime(&bp, &blen, time(0) + exp->m_export.e_ttl);
 	qword_add(&bp, &blen, domain);
 	qword_addeol(&bp, &blen);
 	if (blen <= 0 || cache_write(f, buf, bp - buf) != bp - buf) blen = -1;
diff --git a/support/include/nfslib.h b/support/include/nfslib.h
index 51094886..5a2c6fe1 100644
--- a/support/include/nfslib.h
+++ b/support/include/nfslib.h
@@ -169,6 +169,7 @@ void qword_add(char **bpp, int *lp, char *str);
 void qword_addhex(char **bpp, int *lp, char *buf, int blen);
 void qword_addint(char **bpp, int *lp, int n);
 void qword_adduint(char **bpp, int *lp, unsigned int n);
+void qword_addtime(char **bpp, int *lp, time_t n);
 void qword_addeol(char **bpp, int *lp);
 int qword_get_uint(char **bpp, unsigned int *anint);
 
diff --git a/support/nfs/cacheio.c b/support/nfs/cacheio.c
index 95eeabbd..411a138b 100644
--- a/support/nfs/cacheio.c
+++ b/support/nfs/cacheio.c
@@ -117,6 +117,17 @@ void qword_adduint(char **bpp, int *lp, unsigned int n)
 	*lp -= len;
 }
 
+void qword_addtime(char **bpp, int *lp, time_t n)
+{
+	int len;
+
+	len = snprintf(*bpp, *lp, "%" PRId64 " ", (int64_t)n);
+	if (len > *lp)
+		len = *lp;
+	*bpp += len;
+	*lp -= len;
+}
+
 void qword_addeol(char **bpp, int *lp)
 {
 	if (*lp <= 0)

-- 
2.43.0

