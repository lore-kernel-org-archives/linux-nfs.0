Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797555305;
	b=kFju5ghS0CxHRuWpZswJ+a9PdpVUmqauyPoQpZ4itqqEyHDJYiUhcqR8caA+sJ2e8YUo
	 UDlIBXvqrTktwECC5Ioku0S20b4puH4eaoXIYO+e6ARnSztd2SolZHBZ65h4LnhT4+0Qd
	 6V9QHshZnvFfeqByW0C3UOL0SmrXcpm2/D8l8vA3mJg3epfUni128tU8PbaFmVGWtuG2R
	 Uenv9MUDYg6PJZ2TvqDgj/ffh9vXS+VVxUk4cAztC1fbmGFt/IqepYdeoj2ExQ5kYlznk
	 XImaWsaMDdlHktE/UT9yMv/gyddfU9/Filpjc/1c/SMu9Dw4IlGXORfOV6s2Klx4U5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797555305;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=+g1kctu4wn7FMeWR1D5cd6exnbLxGs39oTILb4uaGsE=;
	b=RPlDdK5gSwNhOIcfUf1lMccHPHYC7eWvcKECiq2Y6Spi3Qq8fgxLnuM1yR4skBIDqDqn
	 aK+O9KFCK0CKMbsIwbDBL9MdKw+ycEmIh0/WzxrMZeXoUhdwDGL/ZpEEDqGxBKqMlqeZg
	 tgeGRYa2mcCUH1inedMidtytTGt+I0KwGhQaAZjHNv17XyEFRwEQAcMPGQTun5q6YEXxR
	 H61bTENPUu2nUb7USOpj7J1AQx9qBmSNzpu3b6/Rrj2gWc1U5BH30Mxf+kB5pK45WojPR
	 IlL4ubiBNToK1/SSdcBDOXYwFrDz7cXmBtxWP73YEdCq5Fb0YnrkOPpF7uUvm2ZZiAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c4epLWif;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D319606A31D
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 00:55:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D319606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c4epLWif
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797555303;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+g1kctu4wn7FMeWR1D5cd6exnbLxGs39oTILb4uaGsE=;
	b=c4epLWifI0voTFgMEbcJ2bUvs93qC1JUSs91ldzj+1L+1bmeNi0LWTkv4rnrNk4GQRvcYt
	7FgGnAYCwfJKGeqef1GzfIOb6fuGHOQ1ALCr4BPtFxQpLCuTD1tn1ru64lbLcf/h0E2/4I
	BquL6BJltk+TkiybR6I6gwPNclg9c4g=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-440-94pHwKJKM-aVqfjGCFDVkg-1; Fri,
 18 Dec 2026 00:54:59 +0000
X-MC-Unique: 94pHwKJKM-aVqfjGCFDVkg-1
X-Mimecast-MFC-AGG-ID: 94pHwKJKM-aVqfjGCFDVkg_1797555298
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D0CD51800471;
	Fri, 18 Dec 2026 00:54:57 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.remote.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 8D2B51956086;
	Fri, 18 Dec 2026 00:54:57 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.redhat.corp (localhost [IPv6:::1])
	by smayhew-thinkpadp1gen4i.remote.csb (Postfix) with ESMTP id AE4B85EE0F18;
	Thu, 17 Dec 2026 19:54:56 -0500 (EST)
From: Scott Mayhew <smayhew@redhat.com>
To: cel@kernel.org,
	jlayton@kernel.org
Cc: neil@brown.name,
	okorniev@redhat.com,
	Dai.Ngo@oracle.com,
	tom@talpey.com,
	linux-nfs@vger.kernel.org
Subject: [PATCH] nfsd: drop the export reference when moving a stateid to the close_lru
Date: Thu, 17 Dec 2026 19:54:56 -0500
Message-ID: <20261218005456.3010179-1-smayhew@redhat.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17

Commit ba0cde5dc81d ("NFSD: Track svc_export in nfs4_stid") made every
stateid hold a reference on the svc_export it was acquired through,
released in nfs4_put_stid().

For NFSv4.0, nfsd4_close() does not free the closed open stateid.
move_to_close_lru() parks it as the openowner's oo_last_closed_stid on
nn->close_lru so a CLOSE replay can be answered, and the laundromat
reaps it only after a lease period.  move_to_close_lru() releases the
file access and the sc_file reference, but it keeps sc_export.  The
export's ex_path pins the exported vfsmount, so unmounting the exported
filesystem fails with EBUSY for up to a lease period after the last
v4.0 client closes its files, even after the client has unmounted and
the path has been unexported.

NFSD_CMD_UNLOCK_EXPORT (exportfs -u) doesn't help.  The revocation walk
in find_one_export_stid() only considers stateids with sc_status == 0,
and SC_STATUS_CLOSED is already set on these.

Nothing uses sc_export on a closed stateid, since closed stateids can't
be used as the parent of new lock or layout stateids.  So drop the
reference in move_to_close_lru() alongside sc_file, using the existing
drop_stid_export() helper.  It clears the pointer under cl_lock to
serialize with nfs4_put_stid().

Fixes: ba0cde5dc81d ("NFSD: Track svc_export in nfs4_stid")
Assisted-by: LLM
Signed-off-by: Scott Mayhew <smayhew@redhat.com>
---
 fs/nfsd/nfs4state.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/fs/nfsd/nfs4state.c b/fs/nfsd/nfs4state.c
index 45c105a1fd2b..5375366b7107 100644
--- a/fs/nfsd/nfs4state.c
+++ b/fs/nfsd/nfs4state.c
@@ -2062,10 +2062,12 @@ static struct nfs4_stid *find_one_sb_stid(struct nfs4_client *clp,
 }
 
 /*
- * Release the export reference an admin-revoked stateid holds,
- * so the svc_export (and its vfsmount) is not pinned until the
- * client issues FREE_STATEID.  sc_export is no longer consulted
- * once SC_STATUS_ADMIN_REVOKED is set.
+ * Release the export reference held by a stateid that is no longer
+ * usable but must stick around for a while: an admin-revoked stateid
+ * awaiting FREE_STATEID, or a closed NFSv4.0 open stateid kept on the
+ * close_lru for CLOSE replay.  This keeps the svc_export (and its
+ * vfsmount) from being pinned in the meantime.  sc_export is no longer
+ * consulted once SC_STATUS_ADMIN_REVOKED or SC_STATUS_CLOSED is set.
  */
 static void drop_stid_export(struct nfs4_client *clp,
 			     struct nfs4_stid *stid)
@@ -6170,6 +6172,7 @@ move_to_close_lru(struct nfs4_ol_stateid *s, struct net *net)
 		put_nfs4_file(s->st_stid.sc_file);
 		s->st_stid.sc_file = NULL;
 	}
+	drop_stid_export(s->st_stid.sc_client, &s->st_stid);
 
 	spin_lock(&nn->client_lock);
 	last = oo->oo_last_closed_stid;
-- 
2.56.1

