Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796336861;
	b=z156M8Q9TMJrp2AaXXTPPhIhsrLfiztTXYNa0fRqb7/sZMjuKwab5PvJQGmcJ2MpouS/
	 iqBkp0nIJqafW6D3cdqs05Bkqjx8QM18fDiCLUaA0EbKcvEut7c/P03YIlc9xcFNnjx+e
	 ivxiuyxaUHZnfUVrsPoMJc+AOJey+ensZfiBjgwjsOvAiQPKlH6F8ZwZ+ThR0Hdzl5Tda
	 6iqFaKlr4UdGc7k1mY2FV4OfQ9GaVbPB3AlMWoAzQFNCLzMcCuIBOwFcaO44ECls5GUBx
	 CSg3oTZ3WzCUwkMiaZeWewoXyYQiohIHzOR5TnWPI5eWWKjxTIactKbYWl3W7VyWu9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796336861;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Level:
	 X-Rspamd-Server:X-Rspamd-Action:X-Spam-Flag:X-Spamd-Result:
	 X-Spam-Score;
	bh=3YYKl869vlxOgKUoL2U44zqkahh/I0cMa59vbul5POc=;
	b=zUE/qW/ZqWhaE+nMN1Ak4wzSNaKqRYQJON1Q8R0+7OZt2yN2z2sFr0uOYNeqUxuuNI2t
	 SiGH874qeF5igLIMt1DgMTtMfxozGIfAtgclXS/7kg4daLVtsSH4WnHYR5IEjlGh9M34K
	 ocH6MpAmc02+32R57C2eMmqmrIh0BCc6OXkHfjYLdqdekNd7hK8wwbz1JxmBG02AbEUdj
	 3CYKwtTaroBuDeWu0NkA88RCCG8Gzo6VXIV0nW57+YBcMsch4DN09g2Fo5cPuFO0a9VYp
	 6DRoeUY1kBmjFzeBQDrfqSl2thGD5jxj3uZbgDfSPfTU4SjQQO3rwFBdDOURC8wWclg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ArXdeF1l;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jbNrMzWX;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88B7606A322
	for <linux-nfs@vger.kernel.org>; Thu,  3 Dec 2026 22:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88B7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=ArXdeF1l;
	dkim=pass (1024-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=susede1 header.b=jbNrMzWX
Received: from kunlun.suse.cz (unknown [IPv6:2a07:de40:b306:2000::2])
	by smtp-out2.suse.de (Postfix) with ESMTP id C89701FB6B;
	Thu,  3 Dec 2026 22:27:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796336859; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3YYKl869vlxOgKUoL2U44zqkahh/I0cMa59vbul5POc=;
	b=ArXdeF1lh2bLaVg4QD0RlDWRyC8i2NMZLzfgjAo5fVgioOYIOdzx09Sgg6bckZ19Eg3Rtt
	X9m6oUSp2VuZtoekoOrtxlXDloFpbYJLsyAuvgA1Y7nVLPIOyVswVZcEoFp+ayHSimO4EF
	PaD29ZboibIgXFH9julAqSlzMgW3S2s=
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.com header.s=susede1 header.b=jbNrMzWX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.com; s=susede1;
	t=1796336858; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:  content-transfer-encoding:content-transfer-encoding;
	bh=3YYKl869vlxOgKUoL2U44zqkahh/I0cMa59vbul5POc=;
	b=jbNrMzWXBfmQCABuDAsWaOTXA8+OTjzlcIZD+lA6R0aOkk5t/RIXC98VEgqRwQ76HvgN7h
	T8fo/ul+UpGRzudGadlfu8yx0bbvlMl9BTdm5n8Z4qWQxnAUawC/kiq81yc/Fb5700MHQT
	gTM3o4ugk/GtkvRSzYd4n6fS02OQ0gA=
From: Anthony Iliopoulos <ailiop@suse.com>
To: Steve Dickson <steved@redhat.com>
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH] nfsidmap: remove unused nfs4_owner_to_gid declaration
Date: Thu,  3 Dec 2026 23:27:18 +0100
Message-ID: <20261203222719.119039-1-ailiop@suse.com>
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
X-Rspamd-Queue-Id: C89701FB6B
X-Spam-Level: 
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Spamd-Result: default: False [-3.86 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	NEURAL_SPAM_SHORT(2.94)[0.981];
	HFILTER_HOSTNAME_UNKNOWN(2.50)[];
	ONCE_RECEIVED(1.20)[];
	RDNS_NONE(1.00)[];
	HFILTER_HELO_IP_A(1.00)[kunlun.suse.cz];
	DWL_DNSWL_LOW(-1.00)[suse.com:dkim];
	MID_CONTAINS_FROM(1.00)[];
	NEURAL_HAM_LONG(-1.00)[-0.997];
	R_MISSING_CHARSET(0.50)[];
	HFILTER_HELO_NORES_A_OR_MX(0.30)[kunlun.suse.cz];
	R_DKIM_ALLOW(-0.20)[suse.com:s=susede1];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	DIRECT_TO_MX(0.00)[git-send-email 2.56.1];
	RCPT_COUNT_TWO(0.00)[2];
	FROM_HAS_DN(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	TO_DN_SOME(0.00)[];
	DKIM_SIGNED(0.00)[suse.com:s=susede1];
	RCVD_COUNT_ZERO(0.00)[0];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.com:dkim,suse.com:email];
	DNSWL_BLOCKED(0.00)[2a07:de40:b306:2000::2:from];
	FROM_EQ_ENVFROM(0.00)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_TRACE(0.00)[suse.com:+]
X-Spam-Score: -3.86

The nfs4_owner_to_gid function was never implemented, clean up its
related declaration and man page entry.

Signed-off-by: Anthony Iliopoulos <ailiop@suse.com>
---
 support/nfsidmap/nfs4_uid_to_name.3 | 2 --
 support/nfsidmap/nfsidmap.h         | 1 -
 2 files changed, 3 deletions(-)

diff --git a/support/nfsidmap/nfs4_uid_to_name.3 b/support/nfsidmap/nfs4_uid_to_name.3
index 8a62d8a3f8d8..c1e2c9a98592 100644
--- a/support/nfsidmap/nfs4_uid_to_name.3
+++ b/support/nfsidmap/nfs4_uid_to_name.3
@@ -27,8 +27,6 @@ nfs4_set_debug \- ID mapping routines used for NFSv4
 .sp
 .BI "int nfs4_owner_to_uid(char *name, uid_t *uid);"
 .sp
-.BI "int nfs4_owner_to_gid(char *name, gid_t *gid);"
-.sp
 .BI "int nfs4_gss_princ_to_ids(char *secname, char *princ, uid_t *uid, gid_t *gid);"
 .sp
 .BI "int nfs4_gss_princ_to_grouplist(char *secname, char *princ, gid_t *groups, int *ngroups);"
diff --git a/support/nfsidmap/nfsidmap.h b/support/nfsidmap/nfsidmap.h
index 5a795684cb4e..7f741be3a084 100644
--- a/support/nfsidmap/nfsidmap.h
+++ b/support/nfsidmap/nfsidmap.h
@@ -59,7 +59,6 @@ int nfs4_gid_to_group_owner(gid_t gid, char *domain, char *name, size_t len);
 int nfs4_name_to_uid(char *name, uid_t *uid);
 int nfs4_name_to_gid(char *name, gid_t *gid);
 int nfs4_owner_to_uid(char *name, uid_t *uid);
-int nfs4_owner_to_gid(char *name, gid_t *gid);
 int nfs4_group_owner_to_gid(char *name, gid_t *gid);
 int nfs4_gss_princ_to_ids(char *secname, char *princ, uid_t *uid, gid_t *gid);
 int nfs4_gss_princ_to_grouplist(char *secname, char *princ, gid_t *groups, int *ngroups);
-- 
2.56.1

