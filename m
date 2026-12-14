Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.228
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282131;
	b=P5tHfXLTORwe2s7ML7OlzrDpifSM+JmQS5UEFDMQ80wq2sQIVSnToaxlyX5WyyLj2ENn
	 26yjikm3wlMQ43anS41Djl5GV1M2j/C3sTU8kU5QGgLUjNHmQoLuTJbKAP1RjZXvVuVyA
	 k5KNX+41EnWprqC7bkRwUdZA0+n7FEeLkFbPji15q0x/cQIdsda/9UVMfAr1AMKHzdJ3k
	 xaKp6X77aLdN+J7lLLo6dKx2ypL9O5cWwNRH7zJIo4dxlWImYd3bWqPuDumcyVwuYzqsY
	 4o1E4MkIx+uLdk77/UTLJsg5vpnFlc6V4PeCvvv6ep0dp7wmrMmGOWKMxVW/bKtknRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9fojtICV9oaBqMKO4pgvFUcw+zCbjf/T0QOr4S9sT5s=;
	b=L4hroYSESJ2gmvdc9phsaiZRs9lKtlvp7idkZmFQl62zrZdIFR01kv33+r7KaVO5xlIH
	 H1QWrhurourEV5/uTYdGDmfpsPxsKlwXmfS6BEGx4joEQnKlF245iHAr+Xsm46lfc9pl5
	 ew1zYg+rEWMBw4yehwxDy/or2ejIO6Ecz5QYg0lDJazX1gWprb9l2HWqnn00WE5Hjw6XD
	 zly5UAeLPNqMWaYqRFKf9eFlGDfWbeTIzg5cHxx2FIBiK7zIflnLXT5rEuMepdf1cpFce
	 c6f7YAs0yejpuZGZN7Rv+JH+qT39Z0KyFy9JA/yNjnFgw00+kYvGNyqv9JA/Vz9XFsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=QfaqqY90;
	arc=none smtp.remote-ip=209.85.215.228
Received: from mail-pg1-f228.google.com (mail-pg1-f228.google.com [209.85.215.228])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C2F7606A32F
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C2F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=QfaqqY90
Received: by mail-pg1-f228.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so856908a12.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282130; x=1797886930; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9fojtICV9oaBqMKO4pgvFUcw+zCbjf/T0QOr4S9sT5s=;
        b=QfaqqY90EIovD17Qu/V9Ba2BhEQ7lP4/b9Zmuik/Bd12wUk5WIrcwIAE94fEVjHMkD
         1aUcwUrko6PphoP5sYnnciAPSK4K1NorjerRsaEwwjWTWBJjG1wV/Wiis1PlsgLWunm5
         mzY/dOKeuqvYxBoj0zkQ1gcQKvzgEm/+FwLt2XEGXcsT11yk6hOYSYvC8zyUAX8KG36t
         vR4GybXt2FVIxg6H/Y1/QmIL4qkiXNXJF8riX0oQMHa0kTPkuvPt/PxSgC6/XcMYJB6L
         HUkBE3FdgJDwy9jUs2QclO1EBclTiFaU5qMkoJdhnMuqN1Bg1J2DWNPTnr/H3VJqw55e
         MZQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282130; x=1797886930;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9fojtICV9oaBqMKO4pgvFUcw+zCbjf/T0QOr4S9sT5s=;
        b=LYzc1DyD9ClpZYJGVJUgIstPhy+/VEXS/bB01kKDE+GAnnxP+L3mvzFDnsBvHljYfl
         ToYr8liZKqhRL1ievvPGZQixpxHWxA0medDXOwlnMBGMAxV6kWXc3fBGipx04oHN1E5p
         CHbq++M744jx1EyMmaMirEBbuZkuPTBI7w3Du4JD2n+Bfy5s0/oopl3pU7qQiVJak/g6
         jAFKLHdjRKRIhpLdkwmSpZNbEHK28ye0r2VvtLUpMuGyesHzHgzvNpHyg8RqvhdebiC6
         iNEFwv4f8dt++HehBVuF52uC2kjo10WFwxKNr8ejBIescNpvqfk5/EDx1pbdGEPSf5W1
         rm3A==
X-Forwarded-Encrypted: i=1; AL+hErHb56cPTz5f/pSdl2yJYLMm0p0MDXIqmmOQKLUGeBL67sac5lo2KIqLDEtnjzOeurJRBDhZL2TGsPw=@vger.kernel.org
X-Gm-Message-State: AB4q+uEdzadBqNRx4TgZQjKbMipEtEDEpmE32YGPOs8SxbtXoWFa0643
	FalvCNIR8kwQyZ2u8p4h2P0LEGaysZ9igEVR2STptLdJhwLFWH3wIUyhjdYUocbEHRrZ7ggoPtz
	PascZji/3HxQ6msxJCJKPacWsdPluWmc4y222
X-Gm-Gg: AZFdTZeCaKt/aytKv31euMJY0yyxdi4l2+YfMk6FEUCCWJzWEfsVrnelOxt96vn3ufV
	ZQVUgD9AR6BDtdfSpz5tXkH9pRQqUbW93KamiDTDwKS843UCFqCf5AO92mjNBNZ17KRmnyucrtn
	Ckg7minbG65LXhMzqbsCFkZi5HYhk9lYtFKaHzYGR1GHl1qBGyHhjtGPTzTKTOjf1H3wl+s5m4/
	5wv+q0eXPc1XRdwchD1bLpLHj+ZUlTXwg2u+k5E1G96Py9LIvlzK0/mnuRw2rcjxFZGBWK4qKrT
	RVrtAhMLimoweMDws7GD9fL6QMkT6R92i7azXGqMu9jb78XU/pY5GmE3PvKnGkxLLBWuJ1eT21E
	LwhdIzW53tjWMJ1IKHv0scQOOIH8KtoSk5W+eT2g=
X-Received: by 2002:a17:902:e80c:b0:2e3:1bb4:6121 with SMTP id d9443c01a7336-2f5047b6db9mr645065ad.49.1797282130467;
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.129])
        by smtp-relay.gmail.com with ESMTPS id d9443c01a7336-2f4b3bc5873sm3410875ad.57.2026.12.14.13.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 1BB50340DD8;
	Mon, 14 Dec 2026 13:01:39 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 06/23] NFS: charge write congestion at RPC
 submission, per target client
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-6-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-6-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209130.3021263.6506636556281411579.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=699;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=3RowGdTlkdkqQbhZbKuxwS3t/os6pgoSEWaTSgAjgcM=;
 b=MCmD1R7bYINnVeuwX7hvNTUpu/4VCvfr/ZoxGslMkHaZbFQNBWsGz5MxA9ha7sv0J/2bgLAFb
 8RAY8QrcnZvBc/hmpU9Lufmfxw4apslrsMDjZFAmnLaZC+fZMegkb1w
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

On Fri, 11 Dec 2026 09:06:12 -0500, Jeff Layton <jlayton@kernel.org> wrote:
> Write congestion is accounted per folio: the count goes up in
> nfs_do_writepage() when the folio is marked for writeback and down
> when writeback ends. That has three problems.
> 
> First, the count goes up before the request is sent. Requests queued
> in a pageio descriptor are counted even though they are not in flight,
> so throttling inside the writeback loop is not safe: N writers whose
> queued requests together exceed the OFF threshold could all wait and
> never be woken.
> 
> [...]

Reviewed-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
