Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.99
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615873;
	b=1YQhNC1Wrg9beTuEogbtdr7snJ++RjDUpctokpwr/blxVbvVrsdeMkKu7iBclNG1p+oX
	 KxpYgzhfC+L76Jk3K81BeOGHtBxBBbbsS0TN2cfEjC3cYze49tkyOTKfFI457883TOEnW
	 7/VnPw2p9boVl3QB6AVWNWqNQ1zCZ9pzyzhlEAZau2N/gCI8uQclfu9AS8REMKhYqp5qC
	 h2S4UM3029xWwrHr7F17tSyXhzkMWKD9WLQPfMVEv8ldawEm9DnN6z5nuH5/kSqKXCTNv
	 fYe6Rlz6azLG40lCbCRR6PgPFiU4FLvCTdTE2OPBCNtW/4JitMz0heu6NT6/iAjHHeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ObGmdlQ4pr3TvHfC5P5BrScZjbVme+fUtgTWPQqqAtE=;
	b=oUidv25YW4cyuN5eplmykR/b5yVVguS5ISxdsMsarLDzoi/PqujzUCSa4uzfaRfBQExe
	 KVm8ZVq11m1Rw+XH2E3YwrQkb2phuZSINCnXRWdTi278R6QTrVR5bWP8QI7Iead2pRvRw
	 O82A8Ez/GDy8tyXd0cFsW9JvN8FwXIv3SRbQCcGBeb/DUldW7KAFjHn0KVVNo7aohXkUh
	 yNCnF9SZ38qRLdWaL+cdUP5BbEbp78XnRpMDGjG8XT5AoQBIAYmh/eDaOZy9Ae2hG91UD
	 f+ia9+FrzVYUvA9SlP1dFL2uY+796kA8/FmcqlDlJgesU0x+xwkUAPOqA2yQ6zNumbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gDBizSOr;
	arc=none smtp.remote-ip=209.85.210.99
Received: from mail-ot1-f99.google.com (mail-ot1-f99.google.com [209.85.210.99])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731E5606A32F
	for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 17:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731E5606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=gDBizSOr
Received: by mail-ot1-f99.google.com with SMTP id 46e09a7af769-8654be80da9so1452692a34.2
        for <linux-nfs@vger.kernel.org>; Fri, 18 Dec 2026 09:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797615872; x=1798220672; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ObGmdlQ4pr3TvHfC5P5BrScZjbVme+fUtgTWPQqqAtE=;
        b=gDBizSOrhGmYx1Q11v0kBVIpymgUe7yMp8ft3zHbwJdplSM5tCr35SNqWdvN7JbXAG
         QyoZOpJ2/sIMBmLkn7twn+JOUzoJCa14bqJ2PwOqK36KO+lwGU0v7/9ZvATVcLrDqVkr
         U3FOtSrQLtzGOTw7Tc5cjcJ91zUFv5ZgpCQf7PuP/Ubfb06KB7o1IQoY5cehD37gxYx5
         ltj7ZzRv/XFS9Y3Yg/7vTYg3lNAjUGAyN9wJBqNp6zoVSQ7n0jwJGTbv7roxUErdgnw1
         +CFO7WMWbM0/39YgL4f3Z6X0o7TKHU5U1UyEQKkRrTfMUcr9hcVT0B9itGIthVMhQLI9
         QxUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797615872; x=1798220672;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ObGmdlQ4pr3TvHfC5P5BrScZjbVme+fUtgTWPQqqAtE=;
        b=QObohL1Tj73c3s5jUCmWPDACRvZOmT2hMW0Uxz5PpP0klaKgHbp0J2jicE+VGg5Qe/
         hS73atsRbpfPTdmqei+sVbJs2AghfDG+nGvRGgihAf7oirlrH/c27wsBEuiuvqPRXqAF
         XIFz1SfBfPC4wkUJYaqTgrfMxFXw1aPaLA/7EdqDk0E6O4Ea1GHs+y7S/iSS1ID3FEZr
         PLVnnbQYk86x1oXvTPfHzLKO1I4As+Z4woHPgr9PpjIha53ljJc9UoNJHad+Tg5MRao7
         RxU4EwFwlV5wfS2yGCDTzGIZXJIsx4thEKruXgGQHNu/yf5L7Pv5pFTVfqVeyy0+vmxV
         YTyw==
X-Forwarded-Encrypted: i=1; AL+hErHY8p0Emgv60InNvJaEHKJVfHM1E6OJhYmA0PeA9On337O3hDFz79dwaI9l9qJNeXU/Xo8ibLx+qs0=@vger.kernel.org
X-Gm-Message-State: AB4q+uF/X1Ml0Xj4UbmCg/X4LqYVZwRhEj+ttyaJJAzE5iEFvEv3zoS6
	dZnAPqfL7TERfjZNI/b5rlduq+/zSzTCnjF5nRWqttmlkntvkqNsqltrsk+Nv2wTSVThl+F0oUy
	G4CPi4da++iwYi1dstY70ePZYnbrQgv+GXBoP
X-Gm-Gg: AZFdTZeEy7B6Z8mAYCmsiDplm4hUzLFGS64+RE9lC/gX/CTAcDYIecWy45btia5LIsq
	otoR9EBYjoNriu5hmo/6wAr/pBuzUkHWg7s3PulU8SKyHEFNKi1lL8LLSH1nTeph0qMYt3AJWe1
	QeBhKdYMh6xkIzPJNRneUYbkPL0OKrP+yfQD7emnSSxTjD5ue6ANVFKJO28pzdy50D9MZRfABeu
	1nmIwcVYqszD3cK7bzdTYHp2wpHUs0rLLAWlJciwZOeIvBzw+WEpIc/eV+H98vvho8a01VC1gZl
	74lvyg+nKRMEyXAzVkmUGwYZqwEXNqXmMsCXGbnhazeZusUZwiK7WdfbD6qFmFrdgFWME/QBxJB
	5MAGBL2iGQXsZUC/awuW4ZAaIKKoVcw6kXtaIGgE/LuGH1jVmZQ==
X-Received: by 2002:a05:6830:3916:b0:864:9b84:7a88 with SMTP id 46e09a7af769-86630424e7bmr4476436a34.21.1797615872430;
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 46e09a7af769-8659621958bsm429420a34.19.2026.12.18.09.44.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 09:44:32 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id A97B13406CC;
	Fri, 18 Dec 2026 09:44:01 -0800 (PST)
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
Subject: Re: [PATCH v3 06/26] NFS: throttle writeback in the writepages
 loop, for all sync modes
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, 
 Tim Menninger <tmenninger@everpuredata.com>, 
 Gary Kim <gakim@janestreet.com>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261218-nfs-write-congestion-v3-6-1da701b0b38a@kernel.org>
References: <20261218-nfs-write-congestion-v3-0-1da701b0b38a@kernel.org>
 <20261218-nfs-write-congestion-v3-6-1da701b0b38a@kernel.org>
Date: Fri, 18 Dec 2026 17:43:58 +0000
Message-Id: <179761583896.1466430.17326287423469010421.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797615841; l=6253;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=vtxXKHDrWO18MmXtTzGyWBIvVBqaYjqyqpl9Qs0VvHc=;
 b=GgP5V0pmiUbge68XsuGluWn+NAXm2FQ83S0xas4pZKBR/4T+Mrq+NJKeqXIZmiTD5OEysnB4u
 Bn/2iH/4ISvDm4NAnnX7Mqz5zmE5efTpE1Wkff4nrWWzc1fEPay5N+a
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> nfs_writepages() checks congestion once, on entry, and only for
> WB_SYNC_NONE:
> 
> - The WB_SYNC_NONE limit dates from when the VM skipped a congested
>   bdi (commit 89a09141df6a ("[PATCH] nfs: fix congestion control")),
>   which only non-integrity writeback may do. Commit 2f1f31042ef0 ("nfs:
>   Block on write congestion") made the skip a wait but kept the limit.
>   Waiting doesn't break integrity, so fsync/close/sync need not be
>   exempt.
> - One call with nr_to_write = LONG_MAX (filemap_fdatawrite(),
>   filemap_flush()) passes the check once and is then unbounded.
> - It checks the MDS; with pNFS the DS isn't known yet.
> 
> The previous patch counts only sent WRITEs, so a writer can wait
> inside the loop without its own queued requests holding the count up:
> 
> - New descriptor flag pg_throttle. nfs_pgheader_init() points the
>   header at the descriptor's pg_congested_clp; charging a WRITE to a
>   congested client stores the client there, with a reference. Only the
>   first is kept: one folio can need several RPCs (large folio,
>   mirrors, striping). The pointer is used only during submission,
>   while the descriptor lives, and is cleared at charge time; the header
>   may be freed once the WRITE starts.
> - After each folio, if a WRITE hit a congested client, nfs_writepages()
>   sends what the descriptor still holds, then waits killably on that
>   client's waitqueue with nothing held. Those requests are locked with
>   folios under writeback, so without the send, callers of
>   folio_wait_writeback() or nfs_lock_and_join_requests() would wait out
>   the congestion too. Cost: one short RPC per congestion event.
> - If sending fails, the error is returned without waiting, as the next
>   folio would have reported it; there may not be one.
> - A fatal signal is passed through writeback_iter() so it releases its
>   folio batch; no further waits and no further passes. It is returned
>   even if writeback_iter() reports an error saved from an earlier
>   folio.
> - After the final nfs_pageio_complete(), background writeback waits
>   too. Otherwise a flusher writing back many small files, each sent in
>   one WRITE from there, would never wait. So does eager writeback:
>   write() on a write=eager mount starts WB_SYNC_ALL writeback of just
>   the bytes it wrote, and a write of up to wsize goes out in that one
>   final WRITE. write() doesn't wait for it, so without this wait an
>   eager writer is never throttled. As for the choice of priority and
>   COMMIT, eager writeback is any writeback on such a mount other than
>   the flusher's and sync(2)'s, so fsync() and close() there wait too,
>   if they send a WRITE at all. Other integrity writeback doesn't wait
>   there, as it goes on to wait for its own WRITEs, and neither does a
>   pass whose final send failed or that got a fatal signal.
> - New tracepoint nfs_write_congestion_skip reports each time a WRITE
>   to a congested client doesn't make the writer wait, and why: a fatal
>   signal, a writeback error, a failed send, or the last WRITE of
>   integrity writeback. It reports the same file and writeback context
>   as nfs_write_congestion_wait.
> - Mounts that share a client share its congestion, so the WRITEs that
>   keep it congested may not be the writer's own. A soft mount can
>   share a client with a hard mount, whose WRITEs to a dead server are
>   retried forever; there the wait ends after as long as one of the soft
>   mount's requests takes to time out (timeo * (retrans + 1)), so that
>   its next WRITE times out and reports the error. And since integrity
>   writeback sends its last WRITE without waiting, enough fsync()
>   callers of small files can keep a client congested while a large
>   fsync() waits for it to clear; integrity writeback waits at most a
>   second at a time. A wait that times out sends the next WRITE and
>   goes on throttling; nfs_write_congestion_wait_done reports it with
>   -ETIMEDOUT.
> - Entry check removed. The check is made once per folio, so a writer
>   can overshoot by one folio, or by one descriptor per mirror (wsize or
>   layout segment boundary), whichever is larger.
> 
> Resend descriptors (MDS fallback, nfs_pageio_resend()), O_DIRECT and
> nfs_writepage_locked() don't set pg_throttle, so nothing waits in
> rpciod or nfsiod.
> 
> WB_SYNC_ALL callers now wait on other WRITEs to the same client. Safe
> because:
> 
> - The state manager and callback thread, which completions may need,
>   do no writeback.
> - Locks these callers hold (i_rwsem in setattr, rename and copy/clone
>   before nfs_wb_all()/nfs_sync_inode()) are per-inode and not needed by
>   completion or recovery.
> - No per-client lock is held across the wait, and these callers
>   already relied on recovery for their own WRITEs.
> 
> Signed-off-by: Jeff Layton <jlayton@kernel.org>

I saw you'll have a v4, but I'd already begun testing so here's my
tested-by anyway in case this sticks around.

Tested v4 on v7.4-rc6 with write=eager, nconnect=16 and the default
nfs_congestion_kb (262144), against an NFSv4.1 flexfiles server whose DS
replies FILE_SYNC, and against knfsd rate-limited to ~470 MB/s. Eager
writers now wait: the congestion_wait events come from the writers
themselves (sync_mode=ALL), charged to the DS client, 10-15 ms per wait.

Compared with v7.4-rc6 on the same flexfiles server (8 runs each, 96
threads 64 KiB / 128 KiB random, and 3 runs of 16 threads x 4 GiB 1 MiB
sequential):

  - WRITE queue time per op: 421 -> 44 ms (64 KiB),
    256 -> 19 ms (128 KiB), 1181 -> 0.2 ms (seq).
  - Peak writeback (seq): 44.8 GB -> 0.23 GB.
  - close() p50: 0.33 -> 0.06 s, 0.18 -> 0.03 s, 2.1 -> 0.01 s.
  - Goodput within run-to-run noise on this server (64 KiB +12%,
    128 KiB -5%, seq +12%; stock's own spread is larger than any
    of these). write() p99 rises from ~0.1 ms to ~17 ms.

Against knfsd at ~470 MB/s (16 threads x 1 GiB seq), close() p50
went from 15.5 s to 1.3 s and WRITE queue time from 5.5 s to 0.5 s,
with the same goodput.

Tested-by: Tim Menninger <tmenninger@everpuredata.com>

-- 
Tim Menninger <tmenninger@everpuredata.com>
