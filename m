Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734707;
	b=bPi3GC5MqB+E8koz0S4lODECWJfexTRjHUbOvTxtwIVhHZPm7RQsPldznkCgQDhRvxXH
	 cQay+lrsmxqZnF4LeuuPAleRbdqS/5RAJbCq/KrqokL4veQ7eLZIhz7GHl7WizvwrLWF7
	 o5nDHe9+S17MYfgy+qiThR/ixMOgVg4I/CiFJF+BPPa1cuyi3730FfAhtRJuhjAUW3Ruz
	 IFkhQiDKlLfc/rKYeLCcNNBSGLmsKlW5SM7+z73Fid2Zd37J7XZ8R6lY0LLhGxsD2EoGe
	 5QprxUZyhhzQCPr8sn6hLZ75oDo9mu8DYkcSJIUjv9IB2C9aJt8W84riwEXX/xf6CCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734707;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Olrlq8/qw2/qFQ0b1V2vBYVCWEo7C7W9gbSP3OBcwOQ=;
	b=YPaCvcVEtmwf+maTkurWvmgw/YQ25w5rVivmKPiYv2mzrpoHiSryPoHlXHjN006Hv/y7
	 ayAW/MDNKKe9eM7kBmz7TJUNCKR/uPavBk3I+5uDPT/jjp82upJwLdW6U+o4pCXNwzbkR
	 PdTGeq+h35bdhPd1UMGc6M36MyM4+cT+libdtC6WADYRF4n4wEcGISTX5OXrjrqSgTHLc
	 YhsMxwSj6/v7BW7v3F99RekGAmb5ILRlmnAc+/EDCRABmJgPhKDZy+rAKTVTo/aXBsd4t
	 P5Cmjbu2qhRa1f66ZwtT1NSsi05SV+mHLeOV3vS2jDuunV+GJt8QEB4j/mFs8nKinBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=TNVwVv24;
	arc=none smtp.remote-ip=209.85.210.54
Received: from mail-ot1-f54.google.com (mail-ot1-f54.google.com [209.85.210.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B648606A334
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B648606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=TNVwVv24
Received: by mail-ot1-f54.google.com with SMTP id 46e09a7af769-8470d7d430fso2212378a34.3
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734706; x=1797339506; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Olrlq8/qw2/qFQ0b1V2vBYVCWEo7C7W9gbSP3OBcwOQ=;
        b=TNVwVv24uTyIVTXsx2yo12IzaORDKIxsGlPsdbPDTY0hDu0aD++rPuyKpwyN6HoQ9O
         jUssqYy9gYptJ/noiETlpLKashE9C+kE9zYnvXVzKLSKhFX08aFzxYA0TeXmbFV1Jq2g
         HgaUkTXdhjN1cqksmMWxO+ACEFYKLI7jxA3BeVNClOo/2qxTvuSwKNXJDalHrvKITw9S
         5RKJMV/Xln08NZWYI6M/OMobV1ReHIpUQh3XBhQHvXpsZjEiElRoN7xDbVs9Ow/ZiseL
         Of+iL85nlOwr+QQ3WmkN5ukyoQH8RepXDqqE4G2xmS2QoUvCxeF5ogMJPNCqh+eq2i/f
         s2Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734706; x=1797339506;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Olrlq8/qw2/qFQ0b1V2vBYVCWEo7C7W9gbSP3OBcwOQ=;
        b=w5lmfDO1Xh3WF55fV/dXgPLJoNTuxd6ppPC6uqE6lLRyVMxZeApxv5dOLspDKySYFR
         fSS+ywshuS4SXryNutHBN9bdhHo0Y/rogNwlAf1apbPwJv1FYfdC6fA7KHB/Xs7zoqFk
         Aj5zPUjRfTWHGYiSWFattCs2dJKIwPjGuMvlSKmMP8+GDtbCX0USJhWHsS8IzVkh0DTH
         paNgWL5Bs2qu1qZnOKnvRyEt5L7xJCuyEU8LsdukXUneI9plrfGmiKYrBV0+yzykZEwz
         DBHLskUXrg3vehF3druCC+/1o0Oj2Y/EAwORNKtkOEtKI1rvp/8t9pmXS22/ZOwmDoLu
         nz4w==
X-Forwarded-Encrypted: i=1; AL+hErFIxs83TkN/yxUdBv6oOAmUn+Q3cNv4W/PBJ+hcXtatYUgkonNcVOtD3Bh3beHMzd+Tq49Gx7uNYzE=@vger.kernel.org
X-Gm-Message-State: APuU4Z9KvKRfjXZNMi9yQ9EojpPxz+Fmv2Quk8Zg2dcO6ibuVgL5/ghe
	IDurh3GksMO2Vff6815ZcgxzVWEDbM2m+/9WJEH8FtLIDwijpSidT+cftxoKT9/1Sbk=
X-Gm-Gg: AZFdTZect+sb3C+zJAMCzIjntFx993xTAPCKVGXYbcqligoWg06vsaV/8y9CAnJSdGc
	Uc/mRYHWXsHGoFdxqzglE2QWg42FoqUENtxZNVbQ4VH526Z9hvz35mzNw4A/uLJI+HQtDAdiD+M
	CwAk94VuGPt7GroUFfVpkX7wMEp0gaHLEj+AsHaEXsnRsmtpHnAzK1pFa8lzjFo0o2tzvlXidj8
	cWvhnK7GBhdpt80ofQ7fCuHCr4rGOGbIHmndWTVIF0dRa2JdNpw+ZAh1r3N0cT+ilVsaPnjT349
	j01LrHIPL64RkMggvSpkGhaHgEFQ+k/jtxosmaeNxDkPzf+C+Fl2gWcHxBeViHgBZ9g7oFpkr/f
	sOK0JznIQudN2RcZa4/orm/6QVgg9Y15RKXUD7JfDIVb55RSXzLAXC7xSiAnJh+bQte4/1tr1VK
	nU3HkCokLPRdYBdVOUU6IZ/3qb9ANLxZaxxk1elhlgjC0ZcrvQRk8u83nWp/xicPc1lsBzuugLs
	f1WkrQRgulkqi53SWur8Bup31c8vNfOuGyij1bjvfDxwmpPk0WkbpfO+7GAsRXh7TlF75e+/AZ0
	NBrJfatmrc6XWXJWPwf+iO9mhpMT2Kwp+n8iwawYZa0vRS1s6hAWV55y8f5lnoT71xvyVDq9
X-Received: by 2002:a05:6830:411a:b0:862:9993:2d27 with SMTP id 46e09a7af769-863f89f9bfdmr12051446a34.20.1796734705853;
        Tue, 08 Dec 2026 04:58:25 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:25 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 01/14] pNFS/flexfiles: end a write when a signal interrupts the DS connect
Date: Tue,  8 Dec 2026 07:58:09 -0500
Message-ID: <8b7337f37a5b975e75e6faf3776d912202cb3c9f.1796732784.git.bcodding@hammerspace.com>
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

Since commit 8c13019a785d ("pNFS/flexfiles: don't report an interrupted DS
connect as a DS error"), nfs4_ff_layout_prepare_ds() returns -ERESTARTSYS
or -EINTR when a signal interrupts the connect to a data server, and
leaves the layout as it is.

ff_layout_pg_init_write() answers every error from
nfs4_ff_layout_prepare_ds() the same way.  When the layout allows I/O
through the MDS, it switches the descriptor to the MDS and sets pg_error
to -EAGAIN.  nfs_writepages() redirties the folio and starts again on
-EAGAIN.  The next pass finds the same layout, the signal is still pending
and the connect is interrupted again, so a task with a fatal signal loops
in nfs_writepages() and never exits.

Set pg_error to the error of the interrupted connect and leave the
descriptor on the layout.  nfs_do_writepage() redirties the folio, and
nfs_writepages() ends on -ERESTARTSYS and -EINTR.

Fixes: 8c13019a785d ("pNFS/flexfiles: don't report an interrupted DS connect as a DS error")
Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/flexfilelayout/flexfilelayout.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c b/fs/nfs/flexfilelayout/flexfilelayout.c
index a03ef583c391..09b5f8c8257a 100644
--- a/fs/nfs/flexfilelayout/flexfilelayout.c
+++ b/fs/nfs/flexfilelayout/flexfilelayout.c
@@ -1192,7 +1192,15 @@ ff_layout_pg_init_write(struct nfs_pageio_descriptor *pgio,
 		ds = nfs4_ff_layout_prepare_ds(pgio->pg_lseg, mirror,
 					       mirror_ds, dss_id, OP_WRITE);
 		if (IS_ERR(ds)) {
+			int err = PTR_ERR(ds);
+
 			nfs4_ff_layout_put_deviceid(mirror_ds);
+			/* A signal interrupted the connect */
+			if (err == -ERESTARTSYS || err == -EINTR) {
+				pnfs_generic_pg_cleanup(pgio);
+				pgio->pg_error = err;
+				return;
+			}
 			if (!ff_layout_no_fallback_to_mds(pgio->pg_lseg))
 				goto out_mds;
 			pnfs_generic_pg_cleanup(pgio);
-- 
2.53.0

