Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601077;
	b=3VNle0q2RcW/gEnEd5RQegPbgvcwMtNsMSo7ph3kmcLEDHt6tAvFS7W+mrVf3VZHFF8X
	 A4rUDiM2v5thhRAKUhUu+QkhoXIS7qjyrsZepOnfDa9tROcDCxjSQUmSxhrZM7O963WV9
	 LaY9pZPy/tmULouWQ4mHBUxS+2dT0JjGWnKqU/5haEbpRFz4LxlUvxK40EAGlnBaiROkI
	 7n5A3fJ1rJzviYTeNhKT58t5Oc78g1cFoaVDCakHTKodNqIMwPapUvQPxoxrw/md7ws+D
	 IWiQP4fWm+NurL/WdKuOR4aPmLhk+YtaalGm4Zlvz+Y0/xstEA/LPa/RDcgmsgCee6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IS/aL7Z0YGrhp5d63BNKi+aBOQ5/VOF9GqZs/mhur4Q=;
	b=hrjFUVc55sY2vUDT/o1KX2NLTg/FlvXugN7mpxQQ8VqI+hvHWNEGhncrA2SX5rH+3VGz
	 7k3gKfaAG2OLk//vhx/SA94mwDmBuh0aLd9h1ABO/jecDK4pYVUg6oAx5VQxPIlp0ioCV
	 VQTPPvGP+uPg8rfst4nf48W4BdA7xImRsZrH2S8eT28TmB2xBpU1sLzc8itIyzPSu93qM
	 Rb6hvpZQQnpsdtuEckIKuczBz7V/0ATEo/+0gx6JZeScEw/R6ZMvreK3wL3RbiylCL1lx
	 35AK7GV0zOQdxDaCx/aHDhjcJBKydoJ5UUc5jRwBTbv4024rsgz/IUCByFspqOSzEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBqto7Zw;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F99606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 30 Dec 2026 03:24:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F99606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sBqto7Zw
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f76bb5e893so57387485ad.2
        for <linux-nfs@vger.kernel.org>; Tue, 29 Dec 2026 19:24:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798601076; x=1799205876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IS/aL7Z0YGrhp5d63BNKi+aBOQ5/VOF9GqZs/mhur4Q=;
        b=sBqto7ZwxrRP0NP4Nn11rN9oSGFPYOedPWaM3/H7XGyiz66MLIBrczulv1tNfTj2+D
         EMmJWCwj/ma/LGeQ6YBSHzLENzdV2YSShO+WBPBmFv+WTZBdC98qiMeKdfEjWBoL7iSY
         pltopZuXNIcV6fnStjGXsKtUO3Ap0gFTprsWy8R/6v/qhMiRpvlwHnPik6XJwXYVmG+G
         4oEgtSyFo9/ERMJNedH1X0E+TE34st4vJmNALSHlht/ylR9o9NLw23QGQm5+Pi5Ki+Hw
         n+JQqlkFlj1eyP/tMi0vroa0NcsrNcR1C4CoAtufkXQlfmB5HF+dARXPTOW3dJb9NwIk
         9dsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601076; x=1799205876;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IS/aL7Z0YGrhp5d63BNKi+aBOQ5/VOF9GqZs/mhur4Q=;
        b=hDjVogG9dZUEelSrC8zpigZX+E7LBgnab9fxh4s9rozmJ72EPArnbmdEQ6AH09edsf
         pP9M/Et/jXPtE31Fm+NxKK2pnkZxb8rzx8DwepRS+l0I9sugrN7fOfuPlWiUMXuXLEKH
         5r6qOo9ZuxUbOGstm8QlKLrWofL4o3LUvkq+BHwsL7W2qA8RxmMcyoHFL2+5BHYc6A2f
         MQvHXTQkaBFGnGX/HGwxC3QAoUkdoGY5H2dDC0DJNMnKC1Q+0uKHwfpQnAOYetchd8vo
         8Fr4MmoCKUdNkUp4EFrErD8AkR1amaC3VhiX3j+08IzD8teDWKM9ElxedwRvF28zbIXW
         3q4Q==
X-Gm-Message-State: AB4q+uEfPHn4vr+k5GNrNgFnCsTJK06ZYLI1YMx7AXA/PorzEtg+dO6o
	dcqGJ1+UTL65ULY2U2Z30V0+qghEkdMIZxorKrNcAMz4jLlWefIwkcgI
X-Gm-Gg: AZFdTZdZ7vyT082WKEO0fsDr4wpnmtGky337oOo/IA2mpJ49M4NlSGpftuO2K7uEfZK
	h2n5bnCq5N0xTD0qIYFDbpgQob5VnDBPDe1zt6d+Jx172o4g6LSVUiGZu5Y7JRhWdUAW6NR77zw
	rl4Cn1aSTHyo3lGj44e58mmcKutkCleQ1pwergDiniNhPWkvMlLpLm5m8WXrZ5nKsxJBTcZ6IbI
	xgkm4kGLFl8aBTcA+L07VZwL3dzW2gcPviu4x1trSRbJFb1AF7pqBuS54ljF2HHGoGSlqDsmRRD
	H/WyRmDMoGt4uID7PZg5Q3MuMaqulhZuCyw0m3NtktgqgP8M3fePpOw7HlFSEJb9COBYpc86ZBm
	+kSuGpWVp8idoJuVu8McNwASSAVk5TZ2sPmc21sZsP9RxtuDvHtmBXtjZxo4Hw8+YmKVi+J/SHM
	Vb2d5gLrEMihPdi70eFdcx3Gru4AiwupnOWRcFfL3wEQcIrYNYLlZvW/MTFWBAsx8OYG6vmunw/
	e0vd/qQYBKs4uv1nSrC0cpX/1l4IoYLMBRrgBN3BPJlpHgX7Ze2VObVWvp1AjV+MtgGKxbMi7qu
	hNuzwns5k7kJgFy7OeBKrlkqE5+GhYgybUEeEoCnujBdPWn4dzs7tSFLTO6aYzB22HXmzsMwDzd
	Q1jeP0wz6Ux3CfeKmSlO4FBj3gtTYfkgVakMB746N0Z8HHduy2evjwyr3hwGEUQBUhPoXpbCGZ8
	ls
X-Received: by 2002:a17:902:ec8a:b0:2ed:790:b8f8 with SMTP id d9443c01a7336-2f77210c0f9mr219064085ad.2.1798601076507;
        Tue, 29 Dec 2026 19:24:36 -0800 (PST)
Received: from fedora (n49-177-87-40.rdl1.qld.optusnet.com.au. [49.177.87.40])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm186461645ad.74.2026.12.29.19.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 19:24:36 -0800 (PST)
From: Ronnie Sahlberg <ronniesahlberg@gmail.com>
To: steved@redhat.com
Cc: linux-nfs@vger.kernel.org
Subject: [PATCH nfs-utils 0/1] gssd: RPCSEC_GSS version 3 contexts
Date: Wed, 30 Dec 2026 13:24:22 +1000
Message-ID: <20261230032423.3129303-1-ronniesahlberg@gmail.com>
X-Mailer: git-send-email 2.56.0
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

This lets rpc.gssd set up RPCSEC_GSS version 3 contexts (RFC 7861) when
the kernel asks for them.

It depends on two other postings:

  [PATCH 00/14] Full Mode Labeled NFS with RPCSEC_GSSv3
  [PATCH libtirpc 0/1] RPCSEC_GSS version 3 contexts

The kernel series defines the upcall and downcall changes: the kernel adds
"rpcsec_gss_version=3" to the upcall, and rpc.gssd appends the version it
used to the downcall. The libtirpc patch adds rpc_gss_seccreate_version(),
which sets up the context.

nfs-utils still builds without the libtirpc patch: configure checks for
the function, and without it rpc.gssd only sets up version 1 contexts.
Nothing changes for kernels that do not ask for a version.

Tested with the patched libtirpc and kernels, mounting with NFSv3 and
NFSv4.2, including the retry after KRB5KRB_AP_ERR_BAD_INTEGRITY. Also
built with an unpatched libtirpc.

AI was used to prepare, test and review this patch. Claude Opus 5.6.

Ronnie Sahlberg (1):
  gssd: set up RPCSEC_GSS version 3 contexts when the kernel asks

 aclocal/libtirpc.m4    |  6 ++++
 utils/gssd/gssd.h      |  1 +
 utils/gssd/gssd_proc.c | 82 +++++++++++++++++++++++++++++++++---------
 3 files changed, 73 insertions(+), 16 deletions(-)


base-commit: 79770ef91411cc2d3f97eb5efdd43a7d39b0070e
-- 
2.56.0

