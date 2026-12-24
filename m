Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=182.48.54.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798088651;
	b=qNGj4DcnwpawXuS3ivvcpt5q7L/S6l22LDXci8KJxaBHZ0iuz5f3sMvCT5643h0Sf5nr
	 HG6tQRB0tWvAbOJ0cNnc2RJizLid0N/jsvDVasIij1/hQCKO9P5TrDDKL/4uzA8iWZ5Hx
	 csqZQpoNb7e5Ax3VFdl534rFsaPCxg0N6eomkWrg/68MF/V15T8G1DLpoqVwJdgvJghH/
	 2C2alr80N/AwrNfVo7SDegiAaEE4MCRrHsF5KJy00Mk5a6IeRXa58ENHA71l1cNEtEhiD
	 ROgXCI0AfxIoIDjpPaXtNo1nGAJ/QzVTfyyf00AXGPiXIZEN0q7Nc2q1c+g+ahAIBsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798088651;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=q4AtsO8YgrnFXe9iCsrhp9VyGHF8gy3k5sraJ3cd9fY=;
	b=TrFVSGQAdq92yDfznGFebTT/U2KcDLwwf0QCvPEQQ9ZuYHD/a6eEtVEJG6XBhcwmUB5N
	 eg/4ftLkmmeLtPgWHMYvHN28cW01YSeVNas3d8DHP1OEOeVc/tBzABQeJ95/zgwxops46
	 +/sXqa+gEc6fFqHr1jgY8y9V6HBYwdi6GbjYcBdkXPhja6JVof6+Bf5RyqRB2lILlPPUe
	 pRkuVWbWgF8ob+sKpcOJJSHRNwbTkfC12cA+GSOZRiTEHtk50hR/ZZOBtra/OSE1BB0js
	 5B39/A+p/haoOBideXUYuQHmUxe99BeUxOczLeO7+K+h3Jq2tLRmgYLtZ/klKvH4m3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=snowrabbit.org;
	spf=pass smtp.mailfrom=snowrabbit.org;
	dkim=pass header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=zS4OCWYu;
	arc=none smtp.remote-ip=182.48.54.220
Received: from bambi.snowrabbit.org (bambi.snowrabbit.org [182.48.54.220])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 11CB8606A334
	for <linux-nfs@vger.kernel.org>; Thu, 24 Dec 2026 05:04:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11CB8606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=snowrabbit.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=snowrabbit.org header.i=@snowrabbit.org header.a=rsa-sha256 header.s=bambi header.b=zS4OCWYu
Received: by bambi.snowrabbit.org (Postfix, from userid 3001)
	id F3668C935A; Thu, 24 Dec 2026 14:04:08 +0900 (JST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=snowrabbit.org;
	s=bambi; t=1798088649;
	bh=KC2MKcYLnezstjmR+1OG1c2pDnEn9H3LUZYTcbxG1vA=;
	h=From:To:Cc:Subject:Date:From;
	b=zS4OCWYuKPrfU4FxTPj3qW+v+AZ4zGR4JM0GZ1JAw/wX4DA2E7Z4aePHN9GZcbMzb
	 9z0K5+V/s8yLNFMPCXPJOe2eSQ00gbC/LpHc325EAnlbL2hMRvFaXRatfYihUL2oTH
	 m2H87kxsygccJ1nnhlT4oVtLHjuMtyn8rUUEcNs297hSrI07fVvNZD1jSrTnr2j3F1
	 Z45yP+IEZloWOY8Hm7ogRfL/SWibuTRqDEFBjT0QPbs2uPZwaPCBONMUvRBJRWilNz
	 nn9laVpV8NvcQJ5SGYL9FnXnDrSwhv+a1ZwoLFDFSlParJ3a4Wy8ftbw5rYie0qZiQ
	 Y5Rgylm4atH5g==
From: Showta Ishizaki <zakinko@snowrabbit.org>
To: steved@redhat.com
Cc: linux-nfs@vger.kernel.org,
	zakinko@snowrabbit.org
Subject: [PATCH] libnfsidmap: do not cut a numeric name down to 32 bits
Date: Thu, 24 Dec 2026 14:04:08 +0900
Message-ID: <20261224050408.25022-1-zakinko@snowrabbit.org>
X-Mailer: git-send-email 2.56.1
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

When no plugin can map an owner or group, id_as_chars() takes it as a
number.  It stores the result of strtol() in a 32-bit id, so where long
has 64 bits "4294967296" becomes 0, and nfsidmap tells the kernel that
the owner is root.  With a 32-bit long, strtol() stops at 2147483647
instead, which is wrong for every larger uid.

Parse into 64 bits and refuse what no uid can hold.  Such a name is then
nobody, like any other that cannot be mapped.

Signed-off-by: Showta Ishizaki <zakinko@snowrabbit.org>
---
I called nfs4_owner_to_uid() and nfs4_group_owner_to_gid() directly, on
x86_64.  4294967296 gave uid 0 and 4294968296 gave uid 1000; with the
patch both are nobody.  0, 1000, -2, 4294967294 and 4294967295 give the
same as before.  I have not run it with a 32-bit long.

 support/nfsidmap/libnfsidmap.c | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/support/nfsidmap/libnfsidmap.c b/support/nfsidmap/libnfsidmap.c
index 5377a0e..1f673ca 100644
--- a/support/nfsidmap/libnfsidmap.c
+++ b/support/nfsidmap/libnfsidmap.c
@@ -41,6 +41,7 @@
 #include <sys/types.h>
 #include <errno.h>
 #include <unistd.h>
+#include <stdint.h>
 #include <stdlib.h>
 #include <stdio.h>
 #include <string.h>
@@ -110,17 +111,20 @@ int idmap_verbosity = 0;
 
 static int id_as_chars(char *name, uid_t *id)
 {
-	long int value;
+	long long value;
 
 	if (name == NULL)
 		return 0;
-	value = strtol(name, NULL, 10);
+	value = strtoll(name, NULL, 10);
+	/* Cut down to 32 bits, 4294967296 would be root. */
+	if (value > UINT32_MAX || value < INT32_MIN)
+		return 0;
 	if (value == 0) {
 		/* zero value ids are valid */
 		if (strcmp(name, "0") != 0)
 			return 0;
 	}
-	*id = (int)value;
+	*id = (uid_t)value;
 	return 1;
 }
 
-- 
2.54.0 (Apple Git-157)

