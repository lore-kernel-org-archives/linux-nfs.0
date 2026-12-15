Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.63.209.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327256;
	b=mZu4G6NrxmlJKRzcMEuGX+9/N1jTUVu+zchcQcW+2suSueV+49KoaT7OwAAFbi3RDABC
	 ogD09EuvE4nX1y5qsZ3VHLEQEqABuiVaXQHV5GNDUoRjGIUht1ZsOOgnKGZAh9vRb0hRv
	 dTfJ9tkoAu7yoLXvScwwmfGcX15ku89r1ftZQT8RN/7MBG2gCvQAe7FQvf1RkbTwkA8pX
	 tDl/rtUC74UpcetZgWGP5qI/LWgqOSnaxYQbon7Pk8vQvUnrzpbAuDZg51Q1GaMmPyPZJ
	 6vsfy1sgU9ZXoRhuEs38PULmpGxH30lJjlNrFi1aqhFoUTambm+ZOHIYgs/MFD3tb8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327256;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Virus-Scanned:X-Virus-Status;
	bh=9fPd8qiC8/b8bq39YknaQa7kec1Zcwx2fld4n0Ibm0o=;
	b=29FLDGz4r0lcgUaAiD5pLY2CJ8jUBLc3cpJjndWCNbdtFDuFah5BfvSNM/O0ZJPCpkvO
	 H+7ba2crGYVBAadcbyjIy3d7pHZR/3ud60NpKGDKQkN1xPOBUJ9kirE0fGhC+xUlyNt7T
	 Kawpn4MC8bZ7EAiTei/7VHrKZvWWQTQGKzOaA+yoZjoQCkSIvYIqUp/79g+x2E+PaUfNF
	 kYj9KX3XVIVMTp+G3KKNNjkEQcb0HXOfYrRj2d0EkZ3+EdSYacF477Xqx7Srt3I6kH2HK
	 W4sFhKk3G05lxfDZmaQoPDZQ42OOxT8AHxXgkpHytAYU2FKgfkHWBQHsF6/VNUjQHBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=emlix.com;
	spf=pass smtp.mailfrom=emlix.com;
	dkim=pass header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=gG+xAS3t;
	arc=none smtp.remote-ip=178.63.209.131
Received: from mx1.emlix.com (mx1.emlix.com [178.63.209.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 078E1606A322
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 09:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 078E1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=emlix.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=emlix.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=emlix.com header.i=@emlix.com header.a=rsa-sha256 header.s=20250930 header.b=gG+xAS3t
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=emlix.com;
	s=20250930; t=1797327226;
	bh=9fPd8qiC8/b8bq39YknaQa7kec1Zcwx2fld4n0Ibm0o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=gG+xAS3tGXD8oJlmJ/MxaJXWDMOtTYzf3rW/lnO5L0G8oTdGWIefLvr3KXnkjOYal
	 zTo/n4YitB2Bbix7fhY3ESRyfkx6DVwommJVVAnt0f8yCxiJpFQagC5qYJ7PJE7koJ
	 3PvWAAIyr2t94SlfngdTALj+wAtLe89irf4FD8+n3bXnUoYUzJg4wvJONBEbOnsP+s
	 o91EzfL3GuD4OfekEXuGCaNA5Wzll/aGz7a4wEmaijJ6u1j0GCk2/LLsX5S5HJc9cK
	 DWDPkROhcqC5h3Zrz9C2t6L4h9DF5jCk43j38WcxanyI+U9zrVglv1UkDsHl3C47pP
	 a/mtEX+c3tvIw==
Received: from mailer.emlix.com (p5098be52.dip0.t-ipconnect.de [80.152.190.82])
	(using TLSv1.2 with cipher ADH-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by mx1.emlix.com (Postfix) with ESMTPS id CAF3F5FC20;
	Tue, 15 Dec 2026 10:33:46 +0100 (CET)
From: Andreas Fried <afried@emlix.com>
Date: Tue, 15 Dec 2026 10:33:18 +0100
Subject: [PATCH nfs-utils 3/5] cltrack: Fix parsing of post-2038 grace
 timestamps.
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
Message-Id: <20261215-2k38-on-32-bit-v1-3-5291812d18d2@emlix.com>
References: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
In-Reply-To: <20261215-2k38-on-32-bit-v1-0-5291812d18d2@emlix.com>
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org, Andreas Fried <afried@emlix.com>
X-Mailer: b4 0.16.0
X-Virus-Scanned: clamav-milter 1.4.6 at mx1.emlix.com
X-Virus-Status: Clean

On 32 bit platforms, long is only 32 bits wide, and can't represent
timestamps after the overflow in 2038. Therefore, use strtoll to parse
grace timestamps.

Also, time_t is either 32 bits or 64 bits wide depending on the libc
(uClibc: always 32, musl: always 64, glibc: configurable).

But the grace_start value ends up as an sqlite3_int64 anyway, so just explicitly
use int64_t throughout, and not worry about time_t differences.

Signed-off-by: Andreas Fried <afried@emlix.com>
---
 utils/nfsdcltrack/nfsdcltrack.c | 18 +++++++++---------
 utils/nfsdcltrack/sqlite.c      |  2 +-
 utils/nfsdcltrack/sqlite.h      |  2 +-
 3 files changed, 11 insertions(+), 11 deletions(-)

diff --git a/utils/nfsdcltrack/nfsdcltrack.c b/utils/nfsdcltrack/nfsdcltrack.c
index 7c1c4bcc..cf988e1a 100644
--- a/utils/nfsdcltrack/nfsdcltrack.c
+++ b/utils/nfsdcltrack/nfsdcltrack.c
@@ -240,23 +240,23 @@ cltrack_lift_grace_period(void)
 
 /*
  * Fetch the contents of the NFSDCLTRACK_GRACE_START env var. If it's not set
- * or there's an error converting it to time_t, then return LONG_MAX.
+ * or there's an error converting it to int64_t, then return INT64_MAX.
  */
-static time_t
+static int64_t
 cltrack_get_grace_start(void)
 {
-	time_t grace_start;
+	int64_t grace_start;
 	char *end;
 	char *grace_start_str = getenv("NFSDCLTRACK_GRACE_START");
 
 	if (!grace_start_str)
-		return LONG_MAX;
+		return INT64_MAX;
 
 	errno = 0;
-	grace_start = strtol(grace_start_str, &end, 0);
+	grace_start = strtoll(grace_start_str, &end, 0);
 	/* Problem converting or value is too large? */
 	if (errno)
-		return LONG_MAX;
+		return INT64_MAX;
 
 	return grace_start;
 }
@@ -264,10 +264,10 @@ cltrack_get_grace_start(void)
 static bool
 cltrack_reclaims_complete(void)
 {
-	time_t grace_start = cltrack_get_grace_start();
+	int64_t grace_start = cltrack_get_grace_start();
 
 	/* Don't query DB if we didn't get a valid boot time */
-	if (grace_start == LONG_MAX)
+	if (grace_start == INT64_MAX)
 		return false;
 
 	return !sqlite_query_reclaiming(grace_start);
@@ -516,7 +516,7 @@ cltrack_gracedone(const char *timestr)
 		return ret;
 
 	errno = 0;
-	gracetime = strtol(timestr, &tail, 0);
+	gracetime = strtoull(timestr, &tail, 0);
 
 	/* did the resulting value overflow? (Probably -ERANGE here) */
 	if (errno)
diff --git a/utils/nfsdcltrack/sqlite.c b/utils/nfsdcltrack/sqlite.c
index cf0c6a45..5fdc4e90 100644
--- a/utils/nfsdcltrack/sqlite.c
+++ b/utils/nfsdcltrack/sqlite.c
@@ -569,7 +569,7 @@ sqlite_remove_unreclaimed(uint64_t grace_start)
  * error, return non-zero.
  */
 int
-sqlite_query_reclaiming(const time_t grace_start)
+sqlite_query_reclaiming(const int64_t grace_start)
 {
 	int ret;
 	sqlite3_stmt *stmt = NULL;
diff --git a/utils/nfsdcltrack/sqlite.h b/utils/nfsdcltrack/sqlite.h
index ba8cdfa8..eb9bda27 100644
--- a/utils/nfsdcltrack/sqlite.h
+++ b/utils/nfsdcltrack/sqlite.h
@@ -27,6 +27,6 @@ int sqlite_remove_client(const unsigned char *clname, const size_t namelen);
 int sqlite_check_client(const unsigned char *clname, const size_t namelen,
 				const bool has_session);
 int sqlite_remove_unreclaimed(const uint64_t grace_start);
-int sqlite_query_reclaiming(const time_t grace_start);
+int sqlite_query_reclaiming(const int64_t grace_start);
 
 #endif /* _SQLITE_H */

-- 
2.43.0

