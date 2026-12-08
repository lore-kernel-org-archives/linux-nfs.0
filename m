Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796701984;
	b=KNRBbBMMxdANIymieRh2PJz1nWg3d/bMsc3ncDY19ZWkZmNVThJCggBLN2OPdxJAtebm
	 RE6GLIG06RV2V6EjUJSDVjfdpUJHdvkvqPmQD1ClqWfY0CkcHv1sZvtH6LZ5x7Qs5Our6
	 RSwad98grHxUd4aMPnK7Qjo5LWKjxeBtaJglYEsHLIAgiAzJzjlG/E6gHUiKYpPX4yKtd
	 al3EIBSsa0NRqxH10qN+yFHdyUBMQxI+ZK3MU0nciWasz6S7ibagxg2rBtbdQMQMiNAKk
	 +ztk3YP9JtBFjv6mD+5QP9OcBdecw53nWFRSrWSdTPpDlGP+sCx4jfoPbc/AaxdSNdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796701984;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=h1Cg3AwowghxDulpqrwBFcpBnh6ebUCxqYAdLP8G+g4=;
	b=AGlaVW8qSwfBZKySR0pynDsMcFqZUUOthuUUpOFn9QMPiXyE4zQJ67VGIRHcz4e19SxY
	 PcCCQLw5yhNYyaRLgrbEkQ9kx5nES6HYCclUYeQmH/yEyV8WM38Y1UWm/cUvdllxML5Hd
	 AIFH9qgjCSXEapLjagocnyF3iQYKkXYz0eHKCHweLISuAJdU1fycZpCk4wkmIryRyV5ge
	 GHFOAas6in+XIoQD2liv/P1vhtFsi5WoaytdnF293ebaJoS2tOgWpErK18kU8KJW7f/TG
	 8YrtzEEGlLqPhL1laJKHnYuhf24vq4HJOuV2VIbpcXTCldAyns6nnWPH/ZT0JH1l9SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf626FyP;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F5AF606A31D
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 03:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F5AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rf626FyP
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-93f2f2edb19so392897285a.0
        for <linux-nfs@vger.kernel.org>; Mon, 07 Dec 2026 19:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796701983; x=1797306783; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h1Cg3AwowghxDulpqrwBFcpBnh6ebUCxqYAdLP8G+g4=;
        b=rf626FyP7QNs2n73GeC0N2wMwebxUHjugND1vNlIf7Jdpa+i6tNVrXfABB9B+NEeo2
         R+UrU0JyzlXNQSfgCpnYEG7AFqNvi4fDucT6dcJM2KCFvBqeo9o2/c4APIvjSm+iNFyg
         eG5d0Vz+GcceyzPk3/d3b3WXPWJ4T7LK0gjuWYdMv3AjhEvKZVMYWMl9a9r/VqCiyfk7
         wArP+9Rvm/fnrBRICnu/q42l9+d56u6mY7StxF7tVRdztBI6ahN1Kxv/OZpuI8p4BBLq
         hfA8zl4m7MtHcejqipBK09k/8wsedZHDaisduoXS+N+xR+NQRZVtDwd/b79NXT1tcnrX
         bOJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701983; x=1797306783;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h1Cg3AwowghxDulpqrwBFcpBnh6ebUCxqYAdLP8G+g4=;
        b=Cq2gu+QouNrGVc+ewSNl2269DwwgjGDTOO9IZ0fqCu5j0CuQAOv2Sj4spB+31B2ZjS
         Ym/0r1k44PqWr7dzh8r2pV/TVU9ygKzL2Hz0+2JAxkiXx3X17XaDud4e4xdK6al9Jo+e
         w/GNMFPSsL33LLYvRV2Utq8f1jmnFzsXt9twDRWsJsQaqt6TCdugUx0TzTQ64deGF9+h
         V+p87W0m5UwHVZ/sC6+FxFbfwhACtyf6E3x9AQkloUUTOrHPehXO00VMJVusx/k24Rok
         DCUbyDLpIheLCfHOXQlln+hZBQjyjDYcVSZF3jYHHMbcNkTpE2zmyWF4Iy18vqZnRpGo
         Ce1w==
X-Gm-Message-State: APuU4Z8vy3awB1n9B13mcEK9ICv3azMNAFd4xtumAfiLrUh1yq+mRd9/
	1MUWvw5X+SVZRsRmyiI0AhNXtDe7VrRzJ3eUUr69i+XlrDO3XRWs3nja
X-Gm-Gg: AZFdTZc3CHBddU/VkDYfr21z4/K+1XjDGrjD7dEsiM5J3N4L99vnc2l6xD+Chy4S/MA
	JJgEiQXX8JJ71zJ7D4yOzRSy8cgd0VQM8l5Wz1o88w5wTGlNQhs2QUdXAu7cLk7IaKToq55t+wV
	K+GELnDx3HyF4AqIR71oIywkZYKOdPsHr3zgtaymW+XNicft7qnk0pOBDdv63aeS5sNE6nryHZM
	4La8yorugAgSNxpI6aIJnZ2dDKMbY8ycTRzhFeSajNONZ8bBWsmFJgrBjSdJ6k8QTf+h6lIilZs
	vA4md8bHa7eQNREwSiyB72eUUeD3Vccs5bvZntIZMroBjXZeRWaVKLUULrYWxd5eFxpG+6WSw6P
	LNDxlU7M3zMR/a1+FePOdiuBGGY/fJmb6Y5baPWHpoAOSQsFybPyshI3Xeke9Xu5f/ZrJFGFu6I
	3mhQl7hPk8ZZRXddiM4bASV7IRyqwdsQqkkEvdJ/3CCO55gIJyX5K6XOl1lgXJeFCfv335Se1Le
	szpYl3iyPeW95GpoCasNVQVyrKQPWdNDsM5t8sjg4cWiwV64ZxcTv+IIQRDFoMJMm+dmxb3sOB1
	CfCQqRDdrPKTMm8yrVt/kz5xe7YMAxgSKIKWy/zTDwSrujSxRuvOHfLKKzlPd2fzk/TpPQJDcWf
	l3o/PUMgXPBO4K0QipRRDjl1vcYV4Vi875HvWZyM=
X-Received: by 2002:a05:620a:3912:b0:94a:7d0a:bc9 with SMTP id af79cd13be357-94a8267ef9cmr1790603485a.2.1796701983017;
        Mon, 07 Dec 2026 19:53:03 -0800 (PST)
Received: from princess.lan (pool-71-174-70-84.bstnma.fios.verizon.net. [71.174.70.84])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4c0492sm1089083585a.22.2026.12.07.19.53.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:53:02 -0800 (PST)
From: Achilles Gaikwad <achillesgaikwad@gmail.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-nfs@vger.kernel.org,
	Achilles Gaikwad <achillesgaikwad@gmail.com>
Subject: [PATCH] NFS: accept the 'nosoftreval' mount option
Date: Mon,  7 Dec 2026 22:52:40 -0500
Message-ID: <20261208035240.45662-1-achillesgaikwad@gmail.com>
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

Commit c74dfe97c104 ("NFS: Add mount option 'softreval'") says that
softreval "can be turned off using the options 'nosoftreval', or
'hard'", and nfs_fs_context_parse_param() handles the negated form, but
the option is declared with fsparam_flag(), which does not accept a
"no" prefix. "mount -o softerr,nosoftreval" fails with "Unknown
parameter 'nosoftreval'", so softerr cannot be used without softreval.

Declare it with fsparam_flag_no(). Also, show "nosoftreval" in
/proc/mounts when softerr is set without softreval: when remounting a
mount not in fstab, mount(8) passes those options back, and
"softerr" alone would turn softreval on again, which the remount
rejects.

Fixes: c74dfe97c104 ("NFS: Add mount option 'softreval'")
Signed-off-by: Achilles Gaikwad <achillesgaikwad@gmail.com>
---
Tested on v7.4-rc6: mount, remount and a server outage, NFSv3 and v4.2.

 fs/nfs/fs_context.c | 2 +-
 fs/nfs/super.c      | 3 +++
 2 files changed, 4 insertions(+), 1 deletion(-)

diff --git a/fs/nfs/fs_context.c b/fs/nfs/fs_context.c
index 0f65cd4aa591..ab6c91925df0 100644
--- a/fs/nfs/fs_context.c
+++ b/fs/nfs/fs_context.c
@@ -207,7 +207,7 @@ static const struct fs_parameter_spec nfs_fs_parameters[] = {
 	fsparam_flag  ("sloppy",	Opt_sloppy),
 	fsparam_flag  ("soft",		Opt_soft),
 	fsparam_flag  ("softerr",	Opt_softerr),
-	fsparam_flag  ("softreval",	Opt_softreval),
+	fsparam_flag_no("softreval",	Opt_softreval),
 	fsparam_string("source",	Opt_source),
 	fsparam_flag  ("tcp",		Opt_tcp),
 	fsparam_u32   ("timeo",		Opt_timeo),
diff --git a/fs/nfs/super.c b/fs/nfs/super.c
index 99e883e7a489..8087279c3a9b 100644
--- a/fs/nfs/super.c
+++ b/fs/nfs/super.c
@@ -456,6 +456,9 @@ static void nfs_show_mount_options(struct seq_file *m, struct nfs_server *nfss,
 		else
 			seq_puts(m, nfs_infop->nostr);
 	}
+	if ((nfss->flags & (NFS_MOUNT_SOFTERR | NFS_MOUNT_SOFTREVAL)) ==
+	    NFS_MOUNT_SOFTERR)
+		seq_puts(m, ",nosoftreval");
 	rcu_read_lock();
 	seq_printf(m, ",proto=%s",
 		   rpc_peeraddr2str(nfss->client, RPC_DISPLAY_NETID));

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
-- 
2.56.1

