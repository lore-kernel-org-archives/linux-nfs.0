Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734708;
	b=UmiDrSEpsEaYfvj0dYBWCnS+EqrB/vfvJ06B1mOm8f72D48I+80aLSH4rGSULnZrcOFz
	 SMSBEN4O2rpMsYX1oexScXpeZfKAO9vtvRWONvLx9E79GcsIZX0JAIbXDLBxievLxkWFR
	 mt8nB+PkJePMp2SLTrUbTUATyb/qqRRDpW1BJz8cvuNXARCK5HW1cocvydhpdUB25noAi
	 KkRK4fgOGkbRiFrA0CAS3LBUBQJk33hXS7hN3QMQEDWrEUF/1PuM+faI7uSOQJUKDchjs
	 IKF73GY/f2oegGR6AhAzpyrOW28UqRkeJznNeSZeJYFknUekpEaidIQEdnZROMuPNIg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734708;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0UYKvMNx3sP2Vafd4D/zD9COCgq0oaRtphTn+fNUhFk=;
	b=w1mqeQLHgiBoVjV86K9J08bZKRDqogUSn5n/+O1ZKAeVE4IISixFBglESGkIAFuy8912
	 /VVtAaKnqU5IekDjhr57E4KzUVnfGbH7+pcUfnVNvny7GEHEoHJuycDCfngEfvZJB9vqf
	 9Tpnlre0CZdz/1SfEY5nXaLtsPA8LFW8uK7rgVBgumKY3xv4gO3ax0Ik5UaxA3OV/S07q
	 My96oAMJfWhFGZMJOXyEzMTQ5WJ82g2/rO91/5VHhWKzpo/SPKKRyb2my8HPfVjRyK+cb
	 HyBVq3A4BlnnVhrM3hKorlA/XW5OJtWL1+Dx6FowCAgPABklD7qHYMA/moGB6x/wiNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=cwpuos8k;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE05606A33C
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 12:58:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE05606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=cwpuos8k
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-863bc454a85so2671706a34.1
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 04:58:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796734707; x=1797339507; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0UYKvMNx3sP2Vafd4D/zD9COCgq0oaRtphTn+fNUhFk=;
        b=cwpuos8kqG0DVzmvIpbZ6F+cVwWsHfVXx9h/OD87R0tkmIP5sYJmPqImk8L8jgfulx
         g4qtjnqrVjSDjpeCfExCz8/esRdC0lmsg+8ScRgBiDyKML/Oe7LXnVIlb11yNrkpraPq
         tK67hKVAv58kmZO1TrIKT0ldBMgtBbrZWnqQu4CzfJbTGCdQfURHP0M08JSA8bdO/Pnd
         gqPuX2vHoxF0jxai1+aqPkU0JeRrVadLpqLBPUQCZpsRb3KlqehJeKei7H2W+o1CtU0J
         ecWSCUo580QQ2cSUp/XhuzUb/MDl7MXf0gHuLzn5oHlkJ+mDFZzT2q41Cp/rIoCifQ2T
         fnaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796734707; x=1797339507;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0UYKvMNx3sP2Vafd4D/zD9COCgq0oaRtphTn+fNUhFk=;
        b=C8gsTI6BbywaiBP+OV/z79XFDSW4tQYTHc48yzK3s8yKtJMkUXphVvFyxa0ueOHdys
         S9AzS8AAvuvO7V31ymTU5e8eR49r3tWkIHB8CUp5+OVlkFjqxyri6urNv+VAm5oL2E2p
         pFn3m6fOWvWPWEifAYqblREC/dkkCViAX3B/hbGAwu7OX0R7+9fF5oQ37SgKDyzKqjN1
         ehjtvlTWWZ1vrGbOn6iFPJ6Jmc7joP/Y6MNlHp5Qc/KsK1uIyl4S5Wa9gfjVwqIRv16y
         tsv+axsYb6lfUMb9GJbRMXfgZOJZ9/VpXGKenv/c1u/SQTI709Y0YNxXWOoarMLrIWMJ
         CrSw==
X-Forwarded-Encrypted: i=1; AL+hErEmn6c3QrTVPDsXYnprSZNOdbjp8IcW8ZwRh4FsMrRk1DtzQbTVzOrE9lmgJOBsUYQC6uTxBU7cLX0=@vger.kernel.org
X-Gm-Message-State: APuU4Z8PcN8XFkWYTDvMIFjEBCLARcRnrMK3AmXKaVZMQk5G+m+Yx8Az
	Hmxp2xnYtLw0oYhTC5HQTNVOr2vyIRSwrLJzMyUUlNlRjFOH5Vgilyx0BnJFna2/isQ=
X-Gm-Gg: AZFdTZet8n9OvPxEFBZfj9JwWvgfWp+Xtx8T0BDfFofOINlOtm3cmBFI5Map2Map3RZ
	Gk3FmF22vTxyqCfktjFWbF6cBGUh47C5TV4Ok2GgVmNeGQrPH9jXO4QnWeKhDLYmPuWiyUJUX2r
	Cp1IDQWJafPsZ1RU8PywfrEKJtfnUitg6N6RxuQQjvYDEGjT/veJqpl98M6yyeCF8ESDq7LsL4R
	9BCKBkepgjA/BLvDrUrI5AnMS4h2+dOM2ic5Eq8vI1+XfJtgbJrI2kMY3UHqSm2vkNo7Viymmjg
	kTB20xc+Bwh2ttlM1Kn7Jw4Mi2HjrRLKw9PDqVkwdhhYZo+23TWKqVfycpn2I0IGUSv1DEw3RoA
	yHcu/Wk9/WYuf+DGtJMHk3dyRcYdfOY8tXXxmfVsg4Y+9igtBGo12bb/F5Uu+qt6/lIDYNzxVxD
	tATd509vQihWz2fk7d70vLko4hZIKzkFK8XKQsTF4lzQm3EZ3S4pqKUS3UhergFhsUDblp6kuav
	fFShGxTbInelWexviK+WI21jxD5EYtqIeMCAbC/3Qu+D5jT9Vdq4mMNvNvYKHfSdrk6MsO9u7K5
	f3LiItwnqi1JBJLlYzkPRljDUsgKrp+AL/fMSqbpEfl4Z3luxtxh2b1SmEZOkdsqUX6We+aq
X-Received: by 2002:a05:6830:4422:b0:863:161f:266b with SMTP id 46e09a7af769-863f89cfb05mr13587080a34.6.1796734707254;
        Tue, 08 Dec 2026 04:58:27 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-863f82f1efcsm14239908a34.13.2026.12.08.04.58.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 04:58:26 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: [PATCH v6 02/14] NFS: don't release the open context from nfs_redirty_request()
Date: Tue,  8 Dec 2026 07:58:10 -0500
Message-ID: <6ca130d2a75b5012b64c971722211db5f4469da7.1796732784.git.bcodding@hammerspace.com>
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

nfs_redirty_request() ends writeback on a request and then releases it.
If the folio is truncated or invalidated in between, that is the last
reference to the request, and with the file closed it is also the last
reference to the open context.  The caller can be writeback: error
cleanup redirties the requests of a descriptor that failed with an error
the server did not return, such as -EAGAIN or -ENOMEM.  Writeback holds
sb->s_umount and has set I_SYNC on the inode, and must not release an
open context.

Take a reference to the request's open context and drop it with
put_nfs_open_context_async().  nfs_write_error() does the same since
commit 355c7c7ad8f6 ("NFS: don't release the open context of a failed
write from writeback").

Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
---
 fs/nfs/write.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/fs/nfs/write.c b/fs/nfs/write.c
index af8735d0d67f..75b9d6f9e172 100644
--- a/fs/nfs/write.c
+++ b/fs/nfs/write.c
@@ -1369,13 +1369,17 @@ static void nfs_initiate_write(struct nfs_pgio_header *hdr,
 static void nfs_redirty_request(struct nfs_page *req)
 {
 	struct nfs_inode *nfsi = NFS_I(nfs_page_to_inode(req));
+	struct nfs_open_context *ctx;
 
+	/* The caller may be writeback, which must not release the context */
+	ctx = get_nfs_open_context(nfs_req_openctx(req));
 	/* Bump the transmission count */
 	req->wb_nio++;
 	nfs_mark_request_dirty(req);
 	atomic_long_inc(&nfsi->redirtied_pages);
 	nfs_page_end_writeback(req);
 	nfs_release_request(req);
+	put_nfs_open_context_async(ctx);
 }
 
 static void nfs_async_write_error(struct list_head *head, int error)
-- 
2.53.0

