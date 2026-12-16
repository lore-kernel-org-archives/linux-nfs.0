Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452320;
	b=ZvzwitDG5MuuwRvw+jF9npVZ6pTFT3wQudgGU9PnJzaI9ngMzEqKxGWfw+pLM5aejaw4
	 6q8i5nuPzFYL1m6fCpQswD8ze0o/NkPfF4hgKoPVJMQ55lhYLP40EkAohddkyi+V8Xhfg
	 l8eTObau9w+2hAqlnAnfiFGQ/WUNgNRaTCuQ65uRVfreePTqBhWyFQs9zlr9cNLvABVAA
	 /W4O4tGO5Vt4zRp6aDFNhv8ShUISK6EsZcrGYKdI17TuHI/sImaG65IXJ9tYgGVlsAFm4
	 gizJ62rLFXJft8PYdmMB0fqLLlBA4MIrTbq4OJ1STwoHNcm0hzSE8PQfS/qRqI8wguA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452320;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xre3XSGP2jcwsuZ5yQuyDJSVSLPobqXREjBKvlHhPtE=;
	b=ZGa1QKYvCmu9zIlzh2lbjLKRexYFqrb4Ua4IM6T8v0ub3qMk0UQDKVfdnDyz1ls4GZVQ
	 wwJmNbQm9ZFgTZL+52H0mm4RNMKFInodSfdDlEPgkwCHGeKGD4mAJjbocm4Q+0dPITw3s
	 cfmQogF8qhWA/UlFQiF9PimGnnjh2uVqRhlIJbB52SXVuu7c2tzfTi9dt3QvjGtbx9L30
	 hdYf6P4SEufpK3PJFZBuQhDgF/J4gSNgaKdeL5W3BDYIvoCVkykS5f1QPRk7YhT3JfKWr
	 vV2ZxV3Xx1XDE3kPjrJ1BtnoIGTkPT9wb6g90n5j11C/5pYIlPZAZxUfLdSqVLXoZJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bacik.io;
	spf=pass smtp.mailfrom=bacik.io;
	dkim=pass header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=l8rq7+st;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=am6dwyUn;
	arc=none smtp.remote-ip=202.12.124.143
Received: from flow-b8-smtp.messagingengine.com (flow-b8-smtp.messagingengine.com [202.12.124.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B431C606A69E
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 20:18:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B431C606A69E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bacik.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bacik.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bacik.io header.i=@bacik.io header.a=rsa-sha256 header.s=fm1 header.b=l8rq7+st;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=am6dwyUn
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 38B5B1300195
	for <linux-nfs@vger.kernel.org>; Wed, 16 Dec 2026 15:18:38 -0500 (EST)
Received: from phl-imap-04 ([10.202.2.82])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 15:18:38 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bacik.io; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797452316; x=1797455916; bh=Xr
	e3XSGP2jcwsuZ5yQuyDJSVSLPobqXREjBKvlHhPtE=; b=l8rq7+stGrFeezvoAt
	8gd5OZyftnT7lPmCd3EcoFG0kIFpwE8RicFuc8zj5gpwasymBBDARh7bq32Jfohz
	1JJBzMbzSTSNmldeb1eF3zKpOKwGA9EXrcIzyxYa4mj1pYn2Gc4tTg3L0u46YLZJ
	gYDm/cTEzlvp9ctv2H1ORsOaeK+HWIFbrD3o69wJqAHXXPPLF+mMUU6Ejp3eBXMx
	XaK8FtuWOzH+cK8dJ/xaHzIL5fCr5ro7n0ZZQbuiEez2C02lK9mPDCxvgKJV5OYU
	AzGwU8CyO4Tmfy1S0clh2Nk+ynj1UECK2zY01TCAmZhxIYwg5Ie06kpDqFnCoZoy
	19dA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797452316; x=1797455916; bh=Xre3XSGP2jcwsuZ5yQuyDJSVSLPo
	bqXREjBKvlHhPtE=; b=am6dwyUn1yA3AtOaqamLhwf52JV2Mk78O+CNneIEVaFZ
	YKOrdyD1xSRqGhWdX4WbVInuYcOID6iuSkp/1swdgB1tEaP4yigTRjaEMAdtLMdB
	bTbE0ynijfnUbbTPKDB3Usw+H59T3DnPae13kOTmqZJ6GgQaiaMjC8S7a7ukXUCe
	LjeKW9fUlFrNIl4QtRJEdSX2DnOmM7oz+CKTZiJi64eYWgco3dnSYanKx2U2Aim1
	BMFYMfGEcmtv/IClCSZgX5yV0b7hj1oDkuxhSr1JP6cfXt3Hdr1DMzCproD39SIN
	xfez8ypTL7zud4JsF+vXKqJvIwLJ+4l5fc6Kv6dnmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bacik.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797452316; d=bacik.io;
	mf=PGpvc2VmQGJhY2lrLmlvPg==;
	rt=PGxpbnV4LW5mc0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:JK4gJWCcLOU7+GsNNcibW87Ewpg5uMpM+ZVh+5b3k+bPS3Q
	POP9pSVV0tjOGT3K4S3a/qGr81JaUa7IoCJYX+pGDybE3SMG5OgKoVi1iyggFbA4
	a4oj4rPpPMHG9ujYX/q3ksVwURBFQoAmyFM2cLJYJ5+iqfh8WK1xy+LiNhW9pGat
	hDlkvrUaU+2MtDIda8zI1MpXJcTGajWo69K2Gbia2Ssbq/pcMEh6J1f8v/7gD27S
	oRzSGyCvDHpcI75+C0QWxjgkIgGG/R92IfAGdA42YxuvN/bje8cpVmSSD1FqtQnp
	S+JukuKkA6Eaxpi1CUJeY/OSIAAU1r+nu/niNJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:LGWLfrfm2xZxpDGIf5fpKsl9TIhpK70oWCE/hwTxjAE=:bTpqfXHsdlOr1fYtsh3B2stpeOsQyHu5kg+w1lE3qvA=;
X-ME-Sender: <xms:HPIia8uAbxBpSnvFNEV6Ux3_AOk717t3WnLnHPkhHdDDP1BPyvljRw>
    <xme:HPIia0QM482SSI71wKiE7xEC3zBqohqs9Aqi_r6MuYMXvyD_3VLt8pXk9nUPbhIbk
    KAaGj2izOyvN8-k0aF1m0JPheo5nnylFC2Uj4W9NbCRTWY-2mMvBwY>
X-ME-Proxy-Cause: dmFkZTEqoNhzQyQ8gNqmeKrMO/1OeEMIr/FDqGgBPmRIgLmydF7bqVwm0ILGdTD43N7yob
    ViKimWctMVJRV1MGBSps1u4H8lIONZ9znUTZPvZM/MV/SXcQMzuT0fX7YDlmFngFobNx7o
    KxX/eSPybFD48UIlNKbcINwxCTZpMPz/5Nh2kUPcyK0s5GtccY3Sr3ku2u+7eImj0axzAL
    mB8cce3kKmkP9DzaNuRo2dm9Ilo37/qjPEilsQfKwgC3rsPSMONCoMCOkV7eEvMvJGpmO/
    3GYsO14hNOH4uQIYKzhdQQs1hMJC8CRm4vHNOVIt5bGSY+Mlg1e7+HgTqCKIXWLrtv2/k0
    rhdbjEFUs+e3TQwtH083D2DGzgHBiVvRKRVKcItdNSgUmEDg7Oohn0RuhpQVrVMqfhLrnI
    zekNcC7+d2j6urKlQr04LjY83d1epB8yEZ7nmkZ/LexU2iU/RmrIqxM/9SgG+NYk4rXcNg
    eQx0CGDcmjc0YKROWgiv5FiQt75pteCBhkV3015zlTj/16tmFPygW7zCuembeVSP5QxYcT
    RbCjMRvwLk2D25NeaEbo+tmTAIUuO/dNSdrHbf0JNyz7vHv5lwKrTC87hbzlHAzL/F5T9g
    f75bY1yWpnvE9TNJNWl1ruRjVoC00iVfvkXaHLQZUPZ0AHCZUEgHQ1EToxqw
X-ME-Proxy: <xmx:HPIiay9UnDJgV6ETFsgdOzC_B9cSsVrb1-6fuo1dTs4or29nvx_VoA>
    <xmx:HPIiazLIJ2_b5yVsp3HKa3klp8_CKmy7XTytZKXyaYA0JUcwhYhiqg>
    <xmx:HPIia4sl7MREXQ-C85GH0xacGjGJ5_084Z0tTm3bbcSBNRc68RUDwA>
    <xmx:HPIiayDFNqBuhTNdAAWr5_yxepVjKoz1uFaqSv08Yq1817vaMAtkhg>
    <xmx:HPIia_ZSB6Dtr8Lg-F7urK4UzF-z6vg5zYV8MleeOOSAFaa9OWkCjJoU>
Feedback-ID: i236e4a9b:Fastmail
Received: by mailuser.phl.internal (Postfix, from userid 501)
	id 8FB03B6006F; Wed, 16 Dec 2026 15:18:36 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AboRKyAqtsLo
Date: Wed, 16 Dec 2026 15:18:11 -0500
From: "Josef Bacik" <josef@bacik.io>
To: "Chuck Lever" <cel@kernel.org>, "Jeff Layton" <jlayton@kernel.org>
Cc: NeilBrown <neil@brown.name>, "Olga Kornievskaia" <okorniev@redhat.com>,
 "Dai Ngo" <Dai.Ngo@oracle.com>, "Tom Talpey" <tom@talpey.com>,
 "Alexander Mikhalitsyn" <alex@amutable.com>, linux-nfs@vger.kernel.org,
 linux-kernel@vger.kernel.org
Message-Id: <20261215-b4-nfsd-trace-ids-v1-1-d70bcd5d3ceb@bacik.io>
Subject: [PATCH] nfsd: don't trace the raw value of a kuid_t
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

The nfsd_vfs_setattr tracepoint has the raw values of a kuid_t and a
kgid_t, which only happen to be the ids in the initial user namespace.

Use from_kuid() and from_kgid() instead.  No functional change.

Signed-off-by: Josef Bacik <josef@bacik.io>
---
 fs/nfsd/trace.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/fs/nfsd/trace.h b/fs/nfsd/trace.h
index 45a5db9def39d..f5493b6c3df47 100644
--- a/fs/nfsd/trace.h
+++ b/fs/nfsd/trace.h
@@ -2691,8 +2691,8 @@ TRACE_EVENT(nfsd_vfs_setattr,
 		__entry->gtime_tv_nsec = guardtime ? guardtime->tv_nsec : 0;
 		__entry->ia_valid = iap->ia_valid;
 		__entry->ia_size = iap->ia_size;
-		__entry->ia_uid = __kuid_val(iap->ia_uid);
-		__entry->ia_gid = __kgid_val(iap->ia_gid);
+		__entry->ia_uid = from_kuid(&init_user_ns, iap->ia_uid);
+		__entry->ia_gid = from_kgid(&init_user_ns, iap->ia_gid);
 		__entry->ia_mode = iap->ia_mode;
 	),
 	TP_printk(
---
base-commit: 6753463c9840447944b42fc0415c085e9093db3a
change-id: 20261215-b4-nfsd-trace-ids-225b9111155b
