Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734716;
	b=wpjinrLZBE6CJsVBHKAPmTzZnl34OqYSnafrGBH4t+b132o4HiHWOvQsGqRkQ6EyXUaU
	 73h1Wzi8TyvSd9od1o6at2P85jRGOyqBBIzx+TKMBufvpq6FB0fVOlMpNNJsN6q1fXtCO
	 gK4zlAJM1sso0Rk/TxQ8jqkP3PB+2jXCyW1NohISw1IoNI7KYOnYAn5QPy7YBfGWoGFQ/
	 YwgUFeHMni8kUP5E6dTZvIEWcgDIsJmXlNMiMk6jUlWWo0Sf/XTeH4vDFlV1rPM87jcBu
	 T5VHH/mikUpjs7GKhyrA2sIg9UgqjUlr1kuHZAaiyKM2OMLYMDAcET531YaJrdiH44w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734716;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NHupr3Dhr9jhi/SCNp0yFOHNkmPitve9qE4zv54RrfY=;
	b=vc0iABFdfL2cM8keDymsfkSGOYDZPoybdviS1q5STSYOTprnKesqJGM7LESObJb6DrPx
	 ve0bcIwS3tM6JOcKyEO3GBsl9yXgUYGy9kGepRXHbZ5LWm5vyiFKaSqzCaGYkIQOqUjjS
	 EbAs6DU43QjKdnUIc4bchIFIdOzcXpF1Q7xisUXHo8tS5xiPth6Kzraq7GYsZrS8xiDYB
	 jjqga66W5VSyRPwo30YnJeXamYznxwcr0J7v+rmdddXE8yDYBVZp+jC5JhsiKq2mTKsVq
	 bhwfSDS2sf4GSZkRhfPOuZf2bMIhEfBZl+dbD8DXaJ34E73JiQ2K1LdFxaY+95nhc5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=CrJMXwUh;
	arc=none smtp.remote-ip=209.85.161.51
Received: from mail-oo1-f51.google.com (mail-oo1-f51.google.com [209.85.161.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A61606A68C
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A61606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=CrJMXwUh
Received: by mail-oo1-f51.google.com with SMTP id 006d021491bc7-71ac9e15640so3072846eaf.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734715; x=1797339515; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NHupr3Dhr9jhi/SCNp0yFOHNkmPitve9qE4zv54RrfY=;
        b=CrJMXwUhiI64EyVTxvuyQIHAFIp4npl05qn6YPwPEjP3WDzpxpPRPbjgUgA2d5vWp2
         Ot97NluGCpmZFYMqaNFYkgxiTKhZIbPxUILmPqvxALWiY/425ol7q+vk9vwppjS9hV2l
         lPovnIhr4mqdYL7OhBXEytohdC6JmnSsCog+HaqvID++AX++0MOo23KWdRYOzI5Myx+l
         GrEE+h9hSUhUPwhKDiBrUYlndyERwKUZZVKQe5YMuWuCH3X2ex5tQM/SMq9PJeIUlv7q
         e43PKlksRg0JwysTxyFAF71PerwIFwWKP1c5IjfSREzk0nyjo16hcPf3pUsPEFdsy2IJ
         5o8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734715; x=1797339515;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NHupr3Dhr9jhi/SCNp0yFOHNkmPitve9qE4zv54RrfY=;
        b=kENdekgvFTAW10XCoIADKtMv7pkJrPWJmYvOhXVOeEQgbC0clzNyLY77n10qzv+7vz
         rQDFLy3ay2aYdKzmvM7lpvrn+HFNHQDBMhySFvnGkXaneh3vRahu4nMxzR8/4CTv0pQd
         FdnqgXflVXYncJCdSpeH0Rwbqp/UN8Htl4fo9v/Uc686fwVVmTA6ATojrGeP6ccvXQfO
         PtzKSDKF5EGsWKbWjhGdU6zEkqEYFOHbMNAFPM1HVNyn0bO+LKmQRdnBkvnzpZWn4DAD
         0p/vH6yDR26UCDRmOm90hspmr5XI3r7IGSVIJgbU2gZ8lRe7wU0p12326SSZEM+xJBc2
         oAJg==
X-Forwarded-Encrypted: i=1; AL+hErFSse/6ZpauiDRYxgHrwoo0aVPiCiA3+83/wt3rL1npMAc007eP6M+tzWdoFxdOKGVRveaOVgx7mkk=@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZNd15t1mExRyvu1cC1bAXKdNkDwCgf70WnvnOYSiQYxsYZ7oG
	Yj3BJWxvwEtCdD9jjL8GgXc6DbveMXDQ4Ml4Lkq2Adl1Vc+TndL5pzVWsNRtrlC3RK7szQ4lR7n
	lTHY3
X-Gm-Gg: AZFdTZeyolP2tHG9Gt2zT4UFlZ6EwFd0lUbBHeq13esMMSiY/se+9Nl4mv+5fk+Obgy
	IAigNhqFxA+vX5f2/CpCuu1GSJKt+cjWTEa3IibedJPtudxUaCjziWFBnyQqNqgwSmg2bilzY4z
	HfuSoRCQ3N+TV3RS7zAJOaZqcSlBUaM6tDwA4aRib09cl1HRV6GEnK/0VCPmWU70gu7Z+t69tUp
	GHClCKpj3o5mftaHnwdaDuHigKdoYg+htmi7XHe/G1iQIged9v9aB1lVpZAciWZfd/UQ7zbsHAg
	E6OF2x+u2FTiBqS1qjWpVdI40VwBOVjR7Xjy6Ts1Bj/4iGE+WJLiAZj30Q/IHI2z7WnMZpTcKSE
	TklAMIEEzSvMUWCH8d6JCm2uoqEUSRQJ2aPKUF7m3sJanRDRvAnT77xtb5UCoYASRozcdn5nkn8
	yF9INsbHxKCMVrD8TUa6jPHa3va4ZAZU7B4qWvnMwqUkNosgonufTt40HmqCdOnUH9vt2cOwWOj
	Ua9Nt+hlxcHLj08Ll6yJT/ZxFcM1pQZPD5GzlADdGoqbYsLXMzSnEHfvU2NKuUXTfPviVKXFm/E
	esrwpkbQvnXKLl/XKMmrsDZ+GNi6W4baJT7a77rXlCyxz1SlPHZUYt9qDNnhEHqkOoc5BCa6oA=
	=
X-Received: by 2002:a05:6820:a70e:20b0:71b:cf5d:a82 with SMTP id 006d021491bc7-71bf203aa91mr8250487eaf.31.1796734715353;
        Tue, 08 Dec 2026 04:58:35 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:34 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 09/14] pNFS/flexfiles: look for a deviceid in the layout's segments
Date: Tue,  8 Dec 2026 07:58:17 -0500
Message-ID: <36455516750c23cef5df671176b65d5cbfe24372.1796732784.git.bcodding@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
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

From: Benjamin Coddington <bcodding@hammerspace.com>

ff_layout_references_deviceid() walks the layout header's mirror list.  A
mirror stays on that list until the last segment that uses it is freed.
The next patch lets a segment stay allocated after it has left the layout
and been returned, and the recovery for a deleted deviceid would then
find a reference in a layout the server no longer counts it in.  If the
layout stateid is still good, that re-establishes the client ID.

Walk the segments on the layout and those waiting for their LAYOUTRETURN.

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 28 ++++++++++++++++++++------
 1 file changed, 22 insertions(+), 6 deletions(-)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index 49fa1894d1a0..b3f9c1abc1ae 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -2715,19 +2715,35 @@ static void ff_layout_cancel_io(struct pnfs_layout_segment *lseg,
 	}
 }
 
-/* Called under @lo's inode i_lock. */
-static bool ff_layout_references_deviceid(struct pnfs_layout_hdr *lo,
-					  const struct nfs4_deviceid *id)
+static bool ff_lseg_references_deviceid(struct pnfs_layout_segment *lseg,
+					const struct nfs4_deviceid *id)
 {
-	struct nfs4_flexfile_layout *flo = FF_LAYOUT_FROM_HDR(lo);
 	struct nfs4_ff_layout_mirror *mirror;
-	u32 dss_id;
+	u32 idx, dss_id;
 
-	list_for_each_entry(mirror, &flo->mirrors, mirrors)
+	for (idx = 0; idx < FF_LAYOUT_MIRROR_COUNT(lseg); idx++) {
+		mirror = FF_LAYOUT_COMP(lseg, idx);
 		for (dss_id = 0; dss_id < mirror->dss_count; dss_id++)
 			if (memcmp(&mirror->dss[dss_id].devid, id,
 				   sizeof(*id)) == 0)
 				return true;
+	}
+	return false;
+}
+
+/* Called under @lo's inode i_lock. */
+static bool ff_layout_references_deviceid(struct pnfs_layout_hdr *lo,
+					  const struct nfs4_deviceid *id)
+{
+	struct pnfs_layout_segment *lseg;
+
+	list_for_each_entry(lseg, &lo->plh_segs, pls_list)
+		if (ff_lseg_references_deviceid(lseg, id))
+			return true;
+	/* The server has these until their LAYOUTRETURN is done */
+	list_for_each_entry(lseg, &lo->plh_return_segs, pls_list)
+		if (ff_lseg_references_deviceid(lseg, id))
+			return true;
 	return false;
 }
 
-- 
2.53.0

