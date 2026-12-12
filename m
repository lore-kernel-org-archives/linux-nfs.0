Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797119654;
	b=mlM9RA3/03XU3ttMEBC/V7OD7ODWlpQqS4SocACXe/Et2yQXFTej7WHpDmpE9QgK0mm9
	 Yi971RoJRsz2cq/dwliNvOTr55NTmBo6alZVU5YDUYS3FWLyT4jO2/dCmzrvkOFhwe9Q3
	 o2SR6312lN3NvRcpXJgN665y2MhiyvvOJskEFetAUJ2sBQe/j10Ij6yHICbp6mxWPYUnb
	 hvJVCRrMd9p4Yic2vqR/OWRCsATqny/8SlwHAlBd0H6DIiiO9HdDgBoq8Wr8Bs9oENYCh
	 +qwWqdf3nKzavF7GHKsMK/mM3jEOtsqoq17GDoxhl/Rw0djySHA7Z/GisfnBCch7zPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797119654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=Va15A5E8QOppZC2qMdRCenPc2RGt6b6d6nkddG2b2k0=;
	b=Ajx6cprbSE0q2QFElCr6FEvvLFdOE4TJEUCIxhjGHxty/kYx11loSeG5s12ehwsibXo0
	 sT6qgUNzEry97jB+td37MjbDDxe30AHeK/shcVXbfsLr6y/Z5EjWl0c+KNHT41i/WXzah
	 j6H5E8v+nBDmdArQwsAtliFMW2CPvrH5TN8V7glk9syftA7xenKALqI/7CR3PvPNtOU74
	 PC3l17l9aUZrOAvnH6hCmJnPeott31Z28WrT4UdcIeFthTTlSCWJMgSK6MCe0WD6WI3Ml
	 hcHDlXW/mMEsbFMQJOhB2i6FhvW2V91VXebL+bjDnu2DvBWqj7ChAABwvnheb3YEivA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxuVAWLG;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D432B606A325
	for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 23:54:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D432B606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pxuVAWLG
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c3441515fso4732785a.0
        for <linux-nfs@vger.kernel.org>; Sat, 12 Dec 2026 15:54:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797119653; x=1797724453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Va15A5E8QOppZC2qMdRCenPc2RGt6b6d6nkddG2b2k0=;
        b=pxuVAWLGj+2mOf/QJTZ0Ae2ymyPvzjIY+TkC9nPjwssOHmTu4BMOBxf4JsU9nVtOQI
         A21oOfFjq71D8u+4UySh5ddyIyUPiD7n5fGqDmxQGhFGNdGhlVRBdjCAizyL7SSAMEmd
         VjwKOAdhZxuzJGu/+KZXYpOuq4/K4h9aeWWgau8ixXGIIS+oytVUc85KIUDrWshU35LJ
         a1huPZijiqzIqVVmstOYr7oRxIBympjw0kRaXdDzBphVDr9ERKLXpT6jbcTREK8Uf+pI
         /T8QoJL2+u+UBUV4asJoEJu0Mm6GrGvp6JeH8j6r3CVTMgOzsJr2psbh/l/5cwjrQCsz
         PQfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797119653; x=1797724453;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Va15A5E8QOppZC2qMdRCenPc2RGt6b6d6nkddG2b2k0=;
        b=RI51VKuCWra+9T9Yu9PrpzcdZPcaaB0UUC1R0y7JcvUUczlkvHYWGr358WzhpYP+dO
         Gh7kSLkU/shtuI1zUM8ffGe3GEYxaj1o6EIkZdjsKypFZtXi0n6lvOQvBZzZpJV/WsJO
         eWd9rkyyFa0FoxU1I5d8pSxuvEHyRI9xNwZIfaEVlPswJQ2Mhgu80KqLlP+LB93uAd39
         YgvFmG/SscuLf0qHEqa03zDmkVLRa/3fpuK0FcSgz6L3XjPMog8u1cUxlZsVL673z0gV
         z9G3DXu3pYH2azhAjzMGitlwAb2XLEZDvp3Dwo2OLWUgglelXhWVBo81+MFWzmIYCmDq
         jEiw==
X-Gm-Message-State: APuU4Z+4W6VgcV9YOm6ERPPCbFUBV3i141h6FF7VN0nrrZWjAbkn2i7J
	oYmWFfBzlV5OcFe217/9fyaOL2+yEbKeLUBQyJsly18VeGBKpL1zp9ajxuhtDoE4/Fw=
X-Gm-Gg: AZFdTZdYl3vDe8blMW918U4LQR71uoJYHc9TNE7nvySNIH7Vg0FwtRAfMDmZdqaYMoD
	N0ds2GDwAJjdOVtAt2VaseduLLN05NyaHX12oFcwMC8MLcd7HqO8Kzs3LLNcCWpz+uAWVY5yWYY
	T7EUDh5XAr5tBDPEHTnYBWNm7ZOnBAqxW8pun9yr6RJ1277yRHHmg8lfIYWFCqZkU+ACfuZhW/a
	tl/fzZEaEt4byGy/8AWnhpouNPDkMzQZeQKXDXJ5OC1zRS1nlOYDAcHqIUgZo1XElf9JeK4LS2L
	foR2PU5xDV4/te6kZCWkGs669T5X/sw79bU21T1gvi/T9y3IU91xI4Opu2hZjJSDF7nix744SdJ
	0fpPBEUlLeyqFrm6gB7tRVHDR++XzgLYLkIn7RAkyn+pHAAQNTQl8afl2kJc3LvZEa8+aamrFD6
	q7UBxOh4qsxIVmyAvknLoIZwU26Na283TysPOpskkHQ6Bpv+6p8NrN0DEn2WxcMtcVLMnTp49jM
	x61jFPbN76GCKpWvcYNvbviJmS3U0Tr3X9Dz+m+zUXye/lGo20vlCv9oI0vNbDUL5kYhhHtn5dh
	TsszvYrQ/4b9gJARhnTzMTOgtjl64HcBAQhZbWGvN5Owvij6KdZmyquAQvR1YoLTGUIulJqkv2r
	tqsNdHlb9ICCdieliroPJlXNIpO7+toErWYs6
X-Received: by 2002:a05:620a:2941:b0:949:7015:7968 with SMTP id af79cd13be357-94af877f639mr555129285a.18.1797119652813;
        Sat, 12 Dec 2026 15:54:12 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4c0828sm16934585a.30.2026.12.12.15.54.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 15:54:12 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Christoph Hellwig <hch@lst.de>,
	NeilBrown <neil@brown.name>,
	Olga Kornievskaia <okorniev@redhat.com>,
	Dai Ngo <Dai.Ngo@oracle.com>,
	Tom Talpey <tom@talpey.com>
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH] NFSD: Don't pass pr_ops status codes to nfserrno()
Date: Sat, 12 Dec 2026 18:53:54 -0500
Message-ID: <20261212235354.30385-1-achillesgaikwad@gmail.com>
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

ops->pr_register() and ops->pr_reserve() return zero on success, a
negative errno on local errors (such as -ENOTTY from dm_call_pr()),
or a positive enum pr_status code (such as PR_STS_IOERR).

Commit 8c6aabd1c72b ("nfsd/blocklayout: use ->get_unique_id instead of
sending SCSI commands") refactored nfsd4_block_get_device_info_scsi()
to jump to out_free_dev and return ret directly instead of -EINVAL.
nfsd4_scsi_proc_getdeviceinfo() passes that return value straight to
nfserrno(), which triggers a warning on positive PR_STS_* values or
unmapped errnos such as -ENOTTY:

  nfsd: non-standard errno: 2
  WARNING: fs/nfsd/vfs.c:118 at nfserrno+0x3a/0x50 [nfsd]

Reproduced on a pNFS SCSI export backed by an LIO iSCSI target when
/etc/target/pr was missing, causing ops->pr_register() to return
PR_STS_IOERR (2). nfserrno() then falls back to nfserr_io
(NFS4ERR_IO), which RFC 8881 Section 15.2 does not permit for
GETDEVICEINFO.

Restore returning -EINVAL on pr_register() and pr_reserve() failure
in nfsd4_block_get_device_info_scsi().

Fixes: 8c6aabd1c72b ("nfsd/blocklayout: use ->get_unique_id instead of sending SCSI commands")
Signed-off-by: Achilles Gaikwad <achillesgaikwad@gmail.com>
---
 fs/nfsd/blocklayout.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/fs/nfsd/blocklayout.c b/fs/nfsd/blocklayout.c
index a1490881a4dc..f52b758838c3 100644
--- a/fs/nfsd/blocklayout.c
+++ b/fs/nfsd/blocklayout.c
@@ -433,6 +433,7 @@ nfsd4_block_get_device_info_scsi(struct super_block *sb,
 	if (ret) {
 		pr_err("pNFS: failed to register key for device %s.\n",
 			sb->s_id);
+		ret = -EINVAL;
 		goto out_free_dev;
 	}
 
@@ -441,6 +442,7 @@ nfsd4_block_get_device_info_scsi(struct super_block *sb,
 	if (ret) {
 		pr_err("pNFS: failed to reserve device %s.\n",
 			sb->s_id);
+		ret = -EINVAL;
 		goto out_free_dev;
 	}
 
-- 
2.56.1

