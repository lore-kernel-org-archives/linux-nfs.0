Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379106;
	b=bHgjDWa0xscTISumM3xbW9Yce4w8w6I0lTSxgh4+FB6fdZx1aPFQM6hvxOfe9tJs6gHp
	 USL9G5xH0iSYWP4aDXMheV50JJALXoR5itJhagyYra5RU/B3VT/aAYV9hJFJupdD7i57L
	 R4M8ohghGpNSh7MwQO1JIalkbJQh7aTTzt260fHREXTxi8cQqXzWifKcl1UI9jn3EsGHm
	 oTgLCN56AfBiNF0LUPhVBKyh515zOXLrx2jzRz0yMHULT22pX2KM5NfpUpvVi4/BCxTyo
	 Ctst5Jshv/fph6ds/K5DKSiMTHB/t/a2SINPrB5+1trU/RcZrt/gWTbYdlX7IRRcjoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=9nyQ0d4U4XesNpQuoh0Z0jImaH4++wp5AQZbLlz7XFM=;
	b=jay7ZwG48y8wg1KbEGdafpeshzbS44BxfCLBVKKGlvfUlgs040ZkFEJKczoc1RC+cELe
	 pjHkCdffya5ebuP/8IJe3vCuxFQ0xinzT5U9rTfzt0vC5ENfbbm+jN+HRdtOF8U5NT7Jg
	 5rK+vwAnkGGP27wqmdg/Ih6ko2T7TPAQMVIJ+7Cn8+6ePuYb6Fda9YiFF6Uxh6AoicpWB
	 e6NHgCBpDTJ2kTnLOhsFpiWxZLBpU2aJeTUaJLosI/cHOtZ0r0a7bQ7SFlYvvDUZVWZUO
	 lvDUT1t5WBXtOkRIIzfxfTMnH4mDqPpW0bPvIke1bm3HUV1ThpGzMt/qOXpktCAH6CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=LcEKD9rY;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68C20606A31F
	for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 23:58:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68C20606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=LcEKD9rY
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-3282db206d3so3341445eec.0
        for <linux-nfs@vger.kernel.org>; Tue, 15 Dec 2026 15:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797379104; x=1797983904; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9nyQ0d4U4XesNpQuoh0Z0jImaH4++wp5AQZbLlz7XFM=;
        b=LcEKD9rY5T2GQ2vsvFuyoZUU2PtznU7VtrntsW412GQG6BNM2IWgfoQwC4uzamfTDT
         ne44snhwuBSwdSuhCifN8kJ5ZM6UNR/tEneTqUDW4v6g38i0gl7hsKOXyAwUWE1oCg0a
         RY6hMHRQDOWTBXy5ZV26SSTQKLOsli8PsfIuuho2ISYWrqFkxWoytc9h5n0C9mcvxqdg
         kQX9UBl3z248+BTgivJJIxBn5EjYbBiJ90lIwoP5af4/2xOpp4UBFCZuCXWu5ZeeQwze
         DkUji2E09UlpS7GYPYJMAsbehUeYunSGPJiktl5Ra5XbmpIw7iCQGOiiZR8Vn/+R/Lht
         cw1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797379104; x=1797983904;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9nyQ0d4U4XesNpQuoh0Z0jImaH4++wp5AQZbLlz7XFM=;
        b=wqChcS9Jd6eUcsg3daVy1HGy4MzXwEmcz0n099fPvjz0mzb04HjjtBFY8Y6qNvYg62
         S3Heo1ShR9oS0ictSVVUQpuLdbmDnTBx5bNdV/QWVKHbr1zHVFk9rYM/FHJDDYh/ommz
         TOHb04e4FB4hNm+GM1+uhCbp7rJzUKzer0izcblvxIurnmDOAUdd2dFqd1YGVz1W+PL8
         hzjWNWGQyikiOPY94klh8g58h7hCbAYD57+vyj3ClIAl17k9+ftwcCAzC82Y+S740HUj
         Ed8LZrdohvmQSiRWfPSCLW2B9emddJnwiGyLmSvGsLz4Ru+yzaGBC2OscCkLE1dF+xTA
         mbzQ==
X-Gm-Message-State: AB4q+uEZohkC2JXKgqbMl337luXzREKuWAP5B0+6x6cabH21ZiVNV9q7
	XZHOYcfGee/xiJUyzLN/jojgL345xpeOS55ZyO95Q2Uiu4lz79S5pciNfRM7XWq5RJerWkhbgiT
	ubIdwcKp5rGNM6Ue8kRixfG2fTYXmsDr3JZ954lmMOm/neza1pIumnFE8h7kFsRO7pxDYsX92Cp
	iVPFzHSkxFTihbIAKh0qAjun3cWfQ5G3sUfMlqRoaznula3DBw/A==
X-Gm-Gg: AZFdTZe5c1juJEpmcFhMKh/jQ7R0rOfVd9UtB63oUf+tsdeKnl7I9zHjlrLniX5HJT0
	5HkHwcdZ7T3e8tvhZOgwssbofj38IvmOnWH3gbiJm8gGb2f4HgWo0EOYRVshTo0eHDtZlLtZTgj
	gzNNYkfEUnO9wunGQkKpwQ/FsidzBufUGgLYZlulr/3F9NOfCR3ZZ/xf/37zErBwZNDIQtyUCgJ
	kwLCv/gJ/3zDng2LcE9iy5NrXLEVZDRPrewjhyLlXqt/SBcuPVj9z19EKnVfv/rbOedWxCMckLl
	9yqeUDMe21sh4Q7UUEFIfu+OWUkpUXvL7p0V7FHtqZ0yEYSiNMKpklJA8CdPsY3edFUmCXBPgyg
	g5+N3tCZdQEarQiaFABMqaiT2LIY4XOXalrkMkK98ShuXN383RoSpm/Qe3exadd79Mpr6pY+hBh
	wmWZgIl+VrrP+PxoMUyejKBhmJqhC6NCx7U1QPhkR/uZh39+5A/yc0ulltuxCFqPaen6GVhK5H4
	C3f2uAI2mwsezyH1GKWQS9ayrwOn3gt22zCwpe1e0qcH62y4CHyRXdkZ4BJYf2FthV9g7SzxEhK
	G+XC7fZFKtuwcMO7vegjlyNxpagGb5xW2qnnvtRUUxorEBnOyC460U8VjNfvccxIhJD5JBxXbu5
	qulG97zkGiFRuyLuKx+ZKNW8=
X-Received: by 2002:a05:693c:310f:b0:386:a0cc:b97d with SMTP id 5a478bee46e88-38a573529c4mr421637eec.4.1797379104185;
        Tue, 15 Dec 2026 15:58:24 -0800 (PST)
Received: from irdv-lubao.dev.purestorage.com ([208.88.158.128])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a417b1d4fsm8262640eec.1.2026.12.15.15.58.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:58:23 -0800 (PST)
From: Lucheng Bao <lubao@everpuredata.com>
To: linux-nfs@vger.kernel.org,
	Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	tmenninger@everpuredata.com,
	jcurley@everpuredata.com,
	Lucheng Bao <lubao@everpuredata.com>
Subject: [PATCH v2 0/3] NFSv4/pNFS: don't trust inode size from MDS while LAYOUTCOMMIT is outstanding
Date: Tue, 15 Dec 2026 23:58:14 +0000
Message-Id: <20261215235817.1045228-1-lubao@everpuredata.com>
X-Mailer: git-send-email 2.34.1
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

When a layout requires LAYOUTCOMMIT, the size reported by the MDS may stay
stale until the commit is processed. The client already keeps i_size
from shrinking while writes are outstanding. This series extends that
protection to an outstanding LAYOUTCOMMIT, and fixes two places where
the client loses track of a LAYOUTCOMMIT.

Patch 1 rejects smaller sizes while a LAYOUTCOMMIT is pending or in
flight.

Patch 2 takes the LAYOUTCOMMIT reply's attribute barrier before
NFS_INO_LAYOUTCOMMITTING is cleared. Otherwise a reply that is applied
late can override the attributes from a LAYOUTCOMMIT or GETATTR that
started after it.

Patch 3 defers a LAYOUTRETURN whose OLD_STATEID refresh fails because a
newer segment is busy. Today that return is treated as complete and the
pending LAYOUTCOMMIT is discarded.

Changes since v1:
- Split the nfs4_layoutcommit_release() change out of patch 1 into its
  own patch (2/3), as requested. It now moves only the attribute
  barrier ahead of pnfs_cleanup_layoutcommit(), not the whole attribute
  update.
- Rewrote the patch 1 changelog to describe the actual race (no
  truncate and no second client) and explain why
  nfs_wcc_update_inode() needs the check.
- Patch 3 is unchanged.

v1: https://lore.kernel.org/all/20261008222843.63319-1-lubao@everpuredata.com/

Lucheng Bao (3):
  NFSv4/pNFS: prevent i_size regression while layoutcommit is
    outstanding
  NFSv4/pNFS: take the LAYOUTCOMMIT attribute barrier before cleanup
  NFSv4/pNFS: defer LAYOUTRETURN after an unsuccessful OLD_STATEID
    refresh

 fs/nfs/inode.c    | 10 ++++++++--
 fs/nfs/nfs4proc.c | 13 +++++++++++--
 2 files changed, 19 insertions(+), 4 deletions(-)


base-commit: 03b7d7c0643bfc79f56f3b94ba170b808d483b79
-- 
2.34.1

