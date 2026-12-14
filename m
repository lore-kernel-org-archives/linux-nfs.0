Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282131;
	b=R2bVKbZPCusmL7YJ7FPBE+t89T4orsAftjfksPhk+g6coq1/H17Z4c9/Cl9CgqhJEb67
	 EPMmuAPFkChuZaFpYmyfBxyEP4xKmq0pH7KEmJEWGj1EbC79eNtLj2McnODMC3SqHNGSS
	 eCH4/8G7FCkc8AM+688UW7XgpIsXdA8SgpGxBnOIf0dytVC88nNVyX1JYVtNJoyVcJX8A
	 9tyKfgwtjt7S0pQCpTZ4+O7VXZrE80cl64Pw+tPNNh1gFxcVvN+d+hzNHg3ZRe3QebzOa
	 LbKy6yfz3CoytCi48GFL49nA2n17MxlVKHvhKBLVo0Mj/n2T4TXJ6zF1NRqohc3038w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282131;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=DuuH9DON12TAOVtFcjEJbOjDjmt/qARo41n42Adz9CA=;
	b=BSJHjbwcIMjx0ePjuuc9U9fm4tP/yNFbdJf19yfQh4KHRsjmiFrKzMGTWLDRae+QDLlq
	 IYVtPRyqH04ougGaJCBNgehP0nbfPVZGeo66LKK2lS597MrAig81SMlXSZ6glFn8lA5G1
	 Zi4xE/JVGemd0Ie/wqNrO97Ld5y8Qh+ZgEn0n2wIPBeLLpHVRxLz8NHkXcgC7PSPuq63y
	 qEUchcOcVlCy/rFVSi00YltSZmHVYwoIPhDdSqLll5Qb6zrajjBqz/qjQFWFUMCRNLozk
	 fOZ66rF03p6HtIaPQL8B7tNcSLHbaXW3g94o+a4243wQ9vBwN6QnK0ARn6CxMfCty6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uCHvs3iO;
	arc=none smtp.remote-ip=209.85.216.100
Received: from mail-pj1-f100.google.com (mail-pj1-f100.google.com [209.85.216.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DE79606A322
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:02:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9DE79606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=uCHvs3iO
Received: by mail-pj1-f100.google.com with SMTP id 98e67ed59e1d1-3b8eab3b6b5so2460773a91.0
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:02:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282130; x=1797886930; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DuuH9DON12TAOVtFcjEJbOjDjmt/qARo41n42Adz9CA=;
        b=uCHvs3iODLTkVbqVcGzLlVG59Tyr8GIXP7gVSSAYAHKrbDuIrUueXKCl+qwrUo8NPS
         sjBD7ovI2fF2uyyQtnrzWq5ugVAl3dbKoOrN2z6T6+FiLHXxXTQFQPS4xmDN/fcjxJUC
         dSUIDInQFbZF9gyW3t9e77UZmqFeRib+Kq6HDoBb/Xsz2bpDemweL9CTSFZogMcTqQDE
         lEGhknD5flQ6LEQnIvuB2JLrIMU26CmgLIe84EfNuoG5E1gsqDeMvNmL4rR+dhX+QTtO
         3AzX/XYmd+6QzBXQzKGn2ZQ4gVI49HAZsaD4WTz/k9SC7JPTKlVqK9jvreWYBRzbThMe
         clGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282130; x=1797886930;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DuuH9DON12TAOVtFcjEJbOjDjmt/qARo41n42Adz9CA=;
        b=E4dh+6aF+1u+wqFGpjIbOCE6xNfyB7114MeWPEeX2AoaXygA/zm+JRy9PBzNrhdH1g
         ZgrsBL3AJqvUqOMB9NFrnDOFINBHsLYMX5s45oCNi6ve8xGOY/GGs5Gq5mXQOegbRhOo
         BqYPnXhp92V+mpZj11zqdm7I5ANr0cMuWK+iFfXYfgUDpekofik1xsNktSNHRzGDQVGH
         msIdalvVKLPz4qfpgSA81rI1HWzJgG8sEZYU0uHPlRWSF4PRRRRychcb7vNB0VlqkqI9
         StKAH2RFgeRpmRgpAQNe0YVpmWloqvFN7BJ4PYo50g21ynt/hYfXZdkJrHyDsD547Yit
         bG8w==
X-Forwarded-Encrypted: i=1; AL+hErGENtwGtDfbz8nzThSOmaNEiLJi0aH1JVjGlPjYNr2rbqMG5vIpMGWJCwH2ArVwQTO9wULd1SJiqYM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFCFJmxWOWyVg/vylv8sd9CnHdqn3uF9PAfQfeFBXEqE1kZZuDX
	arlNIKQrvWEvGfX5Ux4KebEAZB/F2NeY4J2q7zh79YW/ciA0zQswTPgf8ImToUG4Tu7LJAUpFEk
	riOpR0rV64X4P4VKrGaD39+OhI8MN1aMwPqtQ
X-Gm-Gg: AZFdTZc+h6pEobnFtYp1+8LwIFvWBt54saTFLCODlhtWArePuubxNGnwnwDaa7FedKu
	mRV4uvP/K/m9wCS50En019jtyNnHywuSZ64X2ZASF+UFPF2BG+lCefYeTFy8A1g8tDI1DBcBw4f
	aqHHoEbSudcQOOZfqgNzMVivA41GKCIWIIcKjZhzBPdFaP2mmZcoD2/7NIv8rD/IXDqNv8QHE43
	8xvmBFORndIdmrGcVHeF55+oeyTuO6F5idOCJHx6GCd6F1MeLAeziEfl0huGiKhu01sUMcDWS8c
	e3OLfF0vUsY+LVm4uT9OlJ3Oio8YOHkQJsiXUNrpWP5UsOkfD02/f+DolsxuDSWMZmTJVUxm6Q5
	zdVds+9or3B0iNj/DlFcbxDTzyuVrIZHGOHc/dz4=
X-Received: by 2002:a17:90b:5185:b0:3b4:a63:d57a with SMTP id 98e67ed59e1d1-3b8e9d2be74mr6390493a91.1.1797282129915;
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5dc8c1sm385663a91.5.2026.12.14.13.02.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:09 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 0BB7E340697;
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
Subject: Re: [PATCH v2 03/23] NFS: add tracepoints for write congestion
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-3-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-3-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209128.3021263.7015095258795561487.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=1284;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=pNCvoKzpO4j+QOiZa2YLU/mjqihXxpd9x0Aj2Ki03jc=;
 b=vRoKUucLgMTLy0ZRYZY3XGdsI4yfUJVomhK26/mre5N0fWaHpxSnkFAFNKvo6PtdB0VYV2ZpA
 YfWw6WmJJYUDSTK0jYwmhE9RAvKFEae4Yt+GJkPLB0Et6uZcOq455Xh
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> The NFS client throttles buffered writeback once too much data is
> under writeback to a server, but nothing reports when that happens.
> That makes it hard to tell whether the throttle is doing anything, or
> to compare its behaviour across changes.
> 
> Add three tracepoints:
> 
> - nfs_write_congestion_on: the in-flight count rose above the ON
>   threshold and the congested flag was set
> - nfs_write_congestion_off: the count fell below the OFF threshold and
>   the flag was cleared
> - nfs_write_congestion_wait: a writer found the server congested and
>   waits for the flag to clear. If it has cleared in the meantime, the
>   writer doesn't sleep, so this counts waits started, not sleeps.

I've been chasing a write=eager stall and these would help.

1. Caller context on nfs_write_congestion_wait: sync_mode, background vs
   sync, and the fileid. I can't tell a flusher wait from an fsync() or
   write() wait, and that's the distinction I needed.

2. The wait duration, as a wait_done event or elapsed time on wakeup.
   Without it I can't tell whether close() or write() latency comes from
   the throttle or the RPC queue.

Just suggestions based on my experience. Take or leave them.

-- 
Tim Menninger <tmenninger@everpuredata.com>
