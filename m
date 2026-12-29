Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798561976;
	b=ELBzyhP41Sl6IhADHtImZQgIvpwtSt6jJdoyATaz8AKYuHgoqO5kOEofafA4sn+X27C6
	 sRKXbqDu0U2fjbTLf/RSPTDp9EzpMoeg3NXGtmg1wrjdOg2R/6wbCc+yth3ak2rhaOqBc
	 L53jpEgIf0cs9aimCtrHmck2Jx7MB3PgEsW0R+1RLkqtTumiAW2Cy91cfKbCpNHs37iWr
	 SXqsXlaHVVjXL9wYh3Di+pdedo9sfZBiK7y4Lrpo0zorn1BAAOTmUQuuEV2JQMDVM+oly
	 VvmiYqvtxUBa2vVwyZPWs8g1aFuFPZ3z8+zExbg5Vvk7nlITh1RHfz9AL5WHjg5TMJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798561976;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v0WL296dVpYZvV0piHVDwMT1Ek4WwyOrhjV3dZh6pX8=;
	b=HvNXSrYxhnsvCywp310jQ00vt2NvHm0IrBlWYViCRAW1VN3C4sj4RTH3gCaB9ZWp35o+
	 zstYxQVmpm+5mQsm5vRpaQ7RK8jEuZHbXjJnAlg3jE/glArrbuBjmKHO6xMzXZ+SQoone
	 Tqgakkob/IC/yihk8x6kzC6ScnPS02hVA+Fjj9bCWuVmrMtaZlDJR9/eUyCsh0ECRuO02
	 WmQfzIOrCOjlhBKNIRa4oiGegMztAud6IQSEkoBHEuO9/aoHwFFS62PEEz7iz9mGGnkBV
	 oAaVvG9poaokemYe5yaANWBvU0TK3J3OuJiLOdyzjxNtm7CiYJgeHaOt43RrAEXHZXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbHsdUke;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81693606A682
	for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 16:32:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81693606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nbHsdUke
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b271e573adso2919901b3a.2
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 08:32:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798561976; x=1799166776; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v0WL296dVpYZvV0piHVDwMT1Ek4WwyOrhjV3dZh6pX8=;
        b=nbHsdUkemzZOG4aiAPeINRKmCdNsp5rrmfZW2doQ0g+hIPytt5MrdMjBhVNnk7v8O0
         PRCgFo8rJAEm4OgwQ2m3NLmFZW7m1AA1DOSYB/HgEy5okAfYkerEj3N3cI7tKhRV7iRx
         gMTGaRcW4fPsUtIJ8CCcn4AvVmD2FDYd4FIob3RsTUx3NpHuqJmXFhHz26ZKhoSnXaGN
         lBT4l/lpPgPsqTO9noefjnmMDdsUWiFW4HniJdy8khGnop9hFu16dOpj4EX8PA5wyHT1
         LTp+wAt2TWCXmbL85nzGu5fgztT/s0CJ3pzZPRMX/4a/AHiGQolrxMj3G2Ow1f/2UzGm
         EcuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798561976; x=1799166776;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v0WL296dVpYZvV0piHVDwMT1Ek4WwyOrhjV3dZh6pX8=;
        b=xtcPQ7IPpsgHx1iuYwkGdRtuFwUoYc8uuSiTCXe9KtivnGwsuMaZ7yFcEi/SbIMGYT
         r5Ghi3L5lBxpYnj+LHPmCri9AAPxT2Rz108BZUF54f4GqYO9v4H6h5bvXmZWdbcgpcAU
         i9LbxhYjpGadhd5U+69t4wXXdxhdg19gcScPKejByXZtu61uKe5DBxhOOgN0E+u6kJfz
         IPVnK8sdEYbb9eRPHtGg/3PPUpcWcLoQD2/zeOYK29rPkCIX1KlkX51dR1rm9t3DziIM
         gMJC2didnAzOkiVBM0HfCPwi60eojJBCghp9I2oR/LY9q8SGCbNN12RBFmLFVlsJJ7/W
         X6EA==
X-Gm-Message-State: AB4q+uF4jR596z1PoUe8uHawEGc1jl2MpT8czhh45i2kZzFniGu9eWL0
	qHkXu9NzRyCfL9IVVUX1AgMIQy+0pgUKDLc7i2nAnGuGbPadw3IH1Zm8DUMPcP3S
X-Gm-Gg: AZFdTZf2I5RRbvVB8nQoAlmhYarteQUK27BPulAv4xcXS6JtAWl8iskVKZSJ4t60V19
	u27QpOPFjsPMXyilJo7hP5lAFYCuFpq/9WRabpgZf0NbVcteJxAITD18XiF0Pe4d6l6bjXDvsE/
	RLzlqpMkfATS9H6KCfc12XJHQ+af6C8sBczMhIL1RbN41eAf79k5sNGjERRXAzw3UqyegnFARr0
	M2+NC+nynX0BstCDoFzIfXIE3p2OC8mJSqyzg5dzyW2M6J+h0AXF8NZtK669NzgujxoC4FbTTvp
	hCjXuio/rBLNEiIjR1cQR8nfNRd3W5CZD+slbppH3nCyNom1GQNZYN2l2DdtS0voF6bco0PCzOZ
	LqqN/hanxpCGzo+EuGpuNW0xRrICn0gf4IbmLj2U902OvepAPhPgzEcA2Aag6x8SqGipAGHz8n5
	tlE7oECmSwmoAvIJrn2QDhEX9mpy/XuuzaCfAYPX+eaM1/YbvGEOdPVxQxFMO9N0aXrxy+OtHMs
	CiRXtWYI8pJLyjWx3jLM46sSMc2cIg5amiTfzrVPpi5KDSOBHPYu++pxEKRLqK1K25gagI96FET
	HBDKPI5E6A8ywCyG1y/Hkee/+ATw8hOBUmmiGpTEkQtfdkO4GnHqX/mN46NrKm+sV1fHsU5p4JC
	5YRMO5dg+8vINafqInCupVNXPiyW/WpKlfSbYvhUn9EHAcyfrF6bwPkRJ772FjLS5yZfxgK/8ti
	A=
X-Received: by 2002:a17:90a:b104:b0:3b1:7329:a127 with SMTP id 98e67ed59e1d1-3bbbb48b5eemr13321612a91.20.1798561975734;
        Tue, 29 Dec 2026 08:32:55 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcb91874e2sm5184322a91.7.2026.12.29.08.32.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 08:32:55 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: linux-nfs@vger.kernel.org
Cc: Chuck Lever <cel@kernel.org>,
	Jeff Layton <jlayton@kernel.org>,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	selinux@vger.kernel.org,
	linux-security-module@vger.kernel.org
Subject: [PATCH 05/14] nfsd: Ask the LSM before setting or testing a byte-range lock
Date: Wed, 30 Dec 2026 02:32:13 +1000
Message-ID: <20261229163222.2650404-6-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
References: <20261229163222.2650404-1-ronniesahlberg@gmail.com>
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

vfs_lock_file() and vfs_test_lock() do not call the LSM's file_lock hook,
so a client could lock a file that its LSM subject may read but not lock.

Call security_file_lock() in LOCK and LOCKT, and export it for that. If
the nfs4_file's file was opened as another subject, ask with a file of
our own from the file cache, so that the LSM does not see us use the
other subject's file. The lock is still set through the nfs4_file's
file, which stays open as long as the lock stateid does. LOCKU needs no
check.

Signed-off-by: Ronnie Sahlberg <ronniesahlberg@gmail.com>
---
 fs/nfsd/nfs4state.c | 41 +++++++++++++++++++++++++++++++++++++++++
 security/security.c |  1 +
 2 files changed, 42 insertions(+)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index e4e759ea3879..ff9b4d914e21 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -40,6 +40,7 @@
 #include <linux/pagemap.h>
 #include <linux/ratelimit.h>
 #include <linux/sunrpc/svcauth_gss.h>
+#include <linux/security.h>
 #include <linux/sunrpc/addr.h>
 #include <linux/jhash.h>
 #include <linux/string_helpers.h>
@@ -9831,6 +9832,34 @@ lookup_or_create_lock_state(struct nfsd4_compound_state *cstate,
 	return status;
 }
 
+/*
+ * nfsd sets and tests byte-range locks with vfs_lock_file() and
+ * vfs_test_lock(), which leave the LSM out: ask it whether the request
+ * may lock, as fcntl() does, as the subject the request acts as. @nf
+ * may be an nfs4_file's file, opened as another subject; the LSM is then
+ * asked with one of our own, opened with @may, or it would see us use
+ * that subject's file.
+ */
+static __be32
+nfsd4_lock_permission(struct svc_rqst *rqstp, struct svc_fh *fhp,
+		      struct nfsd_file *nf, int may, unsigned int type)
+{
+	struct nfsd_file *own = NULL;
+	__be32 status;
+	int err;
+
+	if (!nfsd_file_same_subject(nf)) {
+		status = nfsd_file_acquire(rqstp, fhp, may, &own);
+		if (status)
+			return status;
+		nf = own;
+	}
+	err = security_file_lock(nf->nf_file, type);
+	if (own)
+		nfsd_file_put(own);
+	return nfserrno(err);
+}
+
 /*
  *  LOCK operation 
  */
@@ -9955,6 +9984,12 @@ nfsd4_lock(struct svc_rqst *rqstp, struct nfsd4_compound_state *cstate,
 		goto out;
 	}
 
+	status = nfsd4_lock_permission(rqstp, &cstate->current_fh, nf,
+				       type == F_WRLCK ? NFSD_MAY_WRITE :
+							 NFSD_MAY_READ, type);
+	if (status)
+		goto out;
+
 	if ((lock->lk_type == NFS4_READW_LT ||
 	     lock->lk_type == NFS4_WRITEW_LT) &&
 	    nfsd4_has_session(cstate) &&
@@ -10086,6 +10121,12 @@ static __be32 nfsd_test_lock(struct svc_rqst *rqstp, struct svc_fh *fhp, struct
 	err = nfsd_file_acquire(rqstp, fhp, NFSD_MAY_READ, &nf);
 	if (err)
 		return err;
+	err = nfsd4_lock_permission(rqstp, fhp, nf, NFSD_MAY_READ,
+				    lock->c.flc_type);
+	if (err) {
+		nfsd_file_put(nf);
+		return err;
+	}
 	inode = fhp->fh_dentry->d_inode;
 	inode_lock(inode); /* to block new leases till after test_lock: */
 	err = nfserrno(nfsd_open_break_lease(inode, NFSD_MAY_READ));
diff --git a/security/security.c b/security/security.c
index c50f833d55a6..96d444bba42f 100644
--- a/security/security.c
+++ b/security/security.c
@@ -2681,6 +2681,7 @@ int security_file_lock(struct file *file, unsigned int cmd)
 {
 	return call_int_hook(file_lock, file, cmd);
 }
+EXPORT_SYMBOL_GPL(security_file_lock);
 
 /**
  * security_file_fcntl() - Check if fcntl() op is allowed
-- 
2.56.0

