Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796136583;
	b=2s3AnwgyL3sSQ4MH0lTvqbOHtUHaFKcOJzUbGgX8GqXqETioAZppLdU16L7p2BF1wk0n
	 ggUQKmz3B/JHNhEwAPuAMXu7aBgE3Vo/Km1v2TM4zzywU8v76mr+WgRQEhVByET5W2qJ7
	 7A81sWrGKB04pjpuDuWdzwfcakEO2S1kX28Ywf4GJ4Qnu8EFU4FpXv3Y+c3RZaIMnbsMc
	 AcOHXkqoLAD+tlw/mywahBlZsw+8DXbQxxTKh3Xk9hCulGhJKtFroutcPW6dJ5umZU73/
	 rpbVfO0HYtl0EmbqM4zLwBAM4eGa79/wF4yxc10Kxeaz2mbObdbsjEm0BBIdsoXJ9Xw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796136583;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Transfer-Encoding:X-Scanned-By;
	bh=04LpRhmXkzhSNLGPDqayD+u8+S7giAJhrvlPUjoYdA4=;
	b=F5u76Di14fOKJ4/+tG9i80FVj4nCLmrMBKGBfza4P35LWDPB0fcrr0q3Cu5B+iuNW1JZ
	 KN1TcRgMILZ9EDz+uoI+SLRxyxsLxQNF5AsBuw4k0SPsT+WMV5P2+dlL3LJXjuEsvMCgS
	 XpnpXb96fKTCaFkXpNY45zMRzGRLsR9WcfI3h1UGRnoxTx0Q6u3ViaAq/KGfp650tWV/4
	 sC6C6d5utgAJmz2cmkSvd3Cz+0gUeNWoh99YdUFqndQlgL88VMNvUNUktHqvyeI4IhdCn
	 HITq5udBNAWknjFpJmXNgoZ/fBknlCzrU43rlq3MiTbcuLTs3Jn8C2QkJa3ZjiXNzVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ROWMT0Iq;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4879C606A32D
	for <linux-nfs@vger.kernel.org>; Tue,  1 Dec 2026 14:49:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4879C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ROWMT0Iq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796136583;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding;
	bh=04LpRhmXkzhSNLGPDqayD+u8+S7giAJhrvlPUjoYdA4=;
	b=ROWMT0Iq7koK8rf1t5OIgdAV0c+f1p8FUwBM9VZP+e6E14Hg/mWKYKFZIet149i32wVaAO
	ACm+SsD2RjsYVjIUnMsFUDLrTq2Cl8LOQYz03cAcA3cfgvTdoyvUSn3P39VKd+r9iFAmny
	DEhFMOHR2OLR19Ejwae5SmJdr0YBacA=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-664-HSgFn-Q6PjKeA7q9sUX1pg-1; Tue,
 1 Dec 2026 14:49:38 +0000
X-MC-Unique: HSgFn-Q6PjKeA7q9sUX1pg-1
X-Mimecast-MFC-AGG-ID: HSgFn-Q6PjKeA7q9sUX1pg_1796136577
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 8DA0D1829E38;
	Tue,  1 Dec 2026 14:49:37 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.remote.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 5B6011801A60;
	Tue,  1 Dec 2026 14:49:34 +0000 (UTC)
Received: from smayhew-thinkpadp1gen4i.redhat.corp (localhost [IPv6:::1])
	by smayhew-thinkpadp1gen4i.remote.csb (Postfix) with ESMTP id CF3ED5D1DBBC;
	Tue, 01 Dec 2026 09:49:30 -0500 (EST)
From: Scott Mayhew <smayhew@redhat.com>
To: steved@redhat.com
Cc: jlayton@kernel.org,
	linux-nfs@vger.kernel.org
Subject: [nfs-utils PATCH 0/6] Miscellaneous fixes
Date: Tue,  1 Dec 2026 09:49:24 -0500
Message-ID: <20261201144930.369297-1-smayhew@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111

The first patch removes 4 files that should not be tracked in git and
updates .gitignore so it doesn't happen again.

The remaining patches fix up a problem where the v1 version of Jeff's
"mountd: fetch root filehandles over netlink" patch somehow got squashed
into my "sm-notify: fix multihomed address rotation and first-attempt
address choice" patch when it was committed.  Note this isn't a straight
revert - since Jeff's commit 3282da1d ("nfsd-iomode-advisor: recommend
read_io= and write_io= for an export") subsequently modified the netlink
header check in configure.ac, the configure.ac changes were omitted from
both the revert and the corrected patches.

Jeff Layton (1):
  mountd: fetch root filehandles over netlink

Scott Mayhew (5):
  Update .gitignore
  Revert "sm-notify: use a separate socket per address family"
  Revert "sm-notify: fix multihomed address rotation and first-attempt
    address choice"
  sm-notify: fix multihomed address rotation and first-attempt address
    choice
  sm-notify: use a separate socket per address family

 .gitignore                           |   5 ++++-
 support/export/cache.c               |   5 ++++-
 systemd/rpc_pipefs.target            |   3 ---
 systemd/var-lib-nfs-rpc_pipefs.mount |  10 ----------
 tools/nfs-fh-verify/nfs-fh-verify    | Bin 145328 -> 0 bytes
 tools/nfsrahead/99-nfs.rules         |   1 -
 6 files changed, 8 insertions(+), 16 deletions(-)
 delete mode 100644 systemd/rpc_pipefs.target
 delete mode 100644 systemd/var-lib-nfs-rpc_pipefs.mount
 delete mode 100755 tools/nfs-fh-verify/nfs-fh-verify
 delete mode 100644 tools/nfsrahead/99-nfs.rules

-- 
2.56.1

