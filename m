Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.227
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797282132;
	b=v6SbAjIV89iSCmbJ7DOR0lWJCw2VYauW39r+z/x4ZiIh32lNlOjpPHM/cY05b4o28BZD
	 qBH+Ay4DOGcOR9rmHhL9Cr19iUYHUMPZlBzngTASSkq4n2M/N0E6IqGVZ2cdCtbQhSBeW
	 OsRVGfqhlsvZpbsGAdxc6RYTapF4GkWJvy4trAkwC/Gi9MKr91veO8JgntfoSv3s8+VXV
	 wGKS72A58+xirx4cYn5ldn1qFP2SSztK91KLe+o9FHkC4diOpUTEe852SlQwK7KrMeI9C
	 U4ocp7rvedhGs1pnjevutukcwfUfVcYhOELdc2BSObaUb0FZpktTPVJh11tred80lYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797282132;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 X-Relaying-Domain:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=Jdyl5qQI7Ebnl1bAdFs/vzZ6PJP2TDvux/33K4czp90=;
	b=naN73FtZprNGpvX5WILzkNaKTuLMjji1H1hf9K5NHS5ijOQxFOPpXAaps0b/rlvuGrcU
	 44WeIIyEiyFnhihhAEqjISxNrRGBcbGtg7nbJoH0nt9PJ1YzrlnJhR75N2e7UgA+tuUWp
	 mXpi/C9VWDvof30byd1gp0GBIXZouX4/14IUSV+xZMcVoSTLBxDv7WMFOUQ8RS12I9zC8
	 Wm27W1nnnTjfBYx/6gILEZ0In+KYW8Tr1MIwy9uwpNJLp4DoBwogfoVVi9MdTaoDCkjNl
	 EK/+Q9wm1C63HnrdiQfcB/Ru7u6UYzhcMUEAHwcqgWO0RwbgcH/gFJduRuIFP1v/KZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=everpuredata.com;
	spf=pass smtp.mailfrom=everpuredata.com;
	dkim=pass header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=J3xX3CQS;
	arc=none smtp.remote-ip=209.85.210.227
Received: from mail-pf1-f227.google.com (mail-pf1-f227.google.com [209.85.210.227])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC0606A337
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 21:02:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CDC0606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=everpuredata.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=everpuredata.com header.i=@everpuredata.com header.a=rsa-sha256 header.s=google header.b=J3xX3CQS
Received: by mail-pf1-f227.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so2492759b3a.2
        for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 13:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=everpuredata.com; s=google; t=1797282131; x=1797886931; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Jdyl5qQI7Ebnl1bAdFs/vzZ6PJP2TDvux/33K4czp90=;
        b=J3xX3CQS63anFBJCZoVMJMFhrb9ubrX2+oZoeXnpib1I819ezF40Sm/GXMBJSPstaW
         odyg2a8qMz6+al6U3ZHmxTgtBQzYkpfmrzIFeMgstyuwhf5Hgz2JCcHne87zAYTWnjfn
         WLNV09lAxrZ1bHLfiVabYlZsXx3xWYoKHGvb8nMgWWMy+UCYAEgNDi32cTINfCb8l9jW
         YqtXX/vthhmtM9y/c6qozYt6NJjjHSDzdUJCxhA0QP98ByMncc0M+fMGH6tOgnKQBja3
         RvCBe18Q7fpfPXZuq8cbT/vT7yRVY9L14Y0cbH+HGDp+osQrk69/vGTzv3B2S9HBuwUQ
         aXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797282131; x=1797886931;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jdyl5qQI7Ebnl1bAdFs/vzZ6PJP2TDvux/33K4czp90=;
        b=TwLpz85kYgl2oWF4wX2jTARZDm1g6M5ostVLkpHcFaH/HlFDF/ApN26YhPzkEOyfZM
         emW81DOgWGs5+JdLKiqWLvKV5a2M2aXyua5fTIUDUFLE0M55ezYlxMs7bYj2+9nkJvcr
         oWUDHVeJYoKMrN7GchyfTmYUWzQPdJ/07c5O4ghaGv9INd3CTo/OA02bIVZvi9zgClwp
         5+hQwLr3LKy+b6pm9AW7jKkMXq9Ijfl1lD44J8VYdS8VAKqbZv+v7oCpABvrAoq7B/F7
         bDen/8b1uvQD4JotQdi5z+UD11yeCT0zPbL5xaThttxJ5uJD5QA0Itip3Z4Gnk0oc+Na
         2k1g==
X-Forwarded-Encrypted: i=1; AL+hErFqOc2cDdhBnLfZy6CysLJmF73EQgk8bQjfDPx0RbGiSAot2wZrT61MbrV981qzpJN/nJmJaejl4JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEpt/ycn6fpm69957L8GWOkFsS7cPJapR7rlaATPg4PhxDa2bQl
	4Ta+3vCkXmGkp9NHD7sgcTeHfl+xU4X+GWXcwom0JXqz6OcCu2Wfa2bHjdc5Jn2tbAZa9I9fj4A
	wnfetoOjccmC0NU7bwH2T5ZeUC7I0V+2QFx7F
X-Gm-Gg: AZFdTZfUC0TkMkDFhphwt9wZ5d0GiA7zZb3iJ8Q09SbyAXw/WjdgGq6JZwBSoGnRKfa
	iMAgmFKKJw7yNVYHn6D5gmVrz2CgrwRCBrPghVj9srVd/cuwUGzL9HS63pm0MRDvd0imzsZIshx
	VokHtWjzGsSs53JHU5ssSraUHjUuN1rMswbjqDou8BW7JOVtekxqVNLyrKwV2fzx0r0J61sX9Hn
	iTE4UOu0S3pe+LzkWXYG4HJK10RlsDZu8qxCFzeMnSkPHIIllwkC3C7SNmJuxUzuRGdhYJZpde0
	0j4mrHWMGOlrBOqCffOCw+/bAybpHNQMak98dh68CGzqDHCAyR4upxs2zvFUtjldG0SfG6FG61A
	2CLGcRA3RPcBrcvhdUiRx7cBewX9/6wVwKMavwM0=
X-Received: by 2002:a17:90b:6cf:b0:3b5:cef6:12b5 with SMTP id 98e67ed59e1d1-3b8ea032235mr5872420a91.66.1797282130933;
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
Received: from c14-smtp-2023.dev.purestorage.com ([208.88.158.128])
        by smtp-relay.gmail.com with ESMTPS id 98e67ed59e1d1-3b92b5dda66sm423000a91.6.2026.12.14.13.02.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 13:02:10 -0800 (PST)
X-Relaying-Domain: everpuredata.com
Received: from irdv-tmenninger.dev.purestorage.com (irdv-tmenninger.dev.purestorage.com [10.32.149.15])
	by c14-smtp-2023.dev.purestorage.com (Postfix) with ESMTPS id 20D76341549;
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
Subject: Re: [PATCH v2 07/23] NFS: throttle writeback in the writepages
 loop, for all sync modes
From: Tim Menninger <tmenninger@everpuredata.com>
To: Jeff Layton <jlayton@kernel.org>
Cc: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, 
 Benjamin Coddington <bcodding@hammerspace.com>, 
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Jan Kara <jack@suse.cz>, 
 Sagi Grimberg <sagi@grimberg.me>, linux-nfs@vger.kernel.org, 
 linux-doc@vger.kernel.org
In-Reply-To: <20261211-nfs-write-congestion-v2-7-decc926ca54e@kernel.org>
References: <20261211-nfs-write-congestion-v2-0-decc926ca54e@kernel.org>
 <20261211-nfs-write-congestion-v2-7-decc926ca54e@kernel.org>
Date: Mon, 14 Dec 2026 21:01:31 +0000
Message-Id: <179728209130.3021263.18311408426546464086.b4-review@b4>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797282098; l=3854;
 i=tmenninger@everpuredata.com; s=20261125; h=from:subject:message-id;
 bh=LaFVY2ksCRUPrMRkxLVtpVcpqXzFP5fsa2ZW0HgtThg=;
 b=j48iuDkjhchUNc/zBuseynrhwm+eAtL+SXrbgTGZ0Nu+/cnevZSJWR2FuaHsk5jzr1wx4YZdd
 p/w7dWUop3CCNitaQoW0FznPDIgN/O8vWBMVdVaKVQ8+q4K+/9vSSU6
X-Developer-Key: i=tmenninger@everpuredata.com; a=ed25519;
 pk=nZPlfTnkwWNTqraxDCv+eNh7JBZRFxAoLY1xeLR6zXI=

> @@ -754,20 +809,55 @@ int nfs_writepages(struct address_space *mapping, struct writeback_control *wbc)
>  		nfs_pageio_init_write(&pgio, inode, priority, false,
>  				      &nfs_async_write_completion_ops);
>  		pgio.pg_io_completion = ioc;
> +		pgio.pg_throttle = 1;
>  		while ((folio = writeback_iter(mapping, wbc, folio, &err))) {
>  			err = nfs_do_writepage(folio, wbc, &pgio);
>  			folio_unlock(folio);
> +			if (!pgio.pg_congested_clp)
> +				continue;
> +			/*
> +			 * Throttle before sending more. On a fatal signal,
> +			 * stop waiting and let writeback_iter() see the
> +			 * error so that it releases its folio batch.
> +			 */
> +			if (err || killed) {

A tracepoint here and at the final send below, with the reason, would
make the cases where a congested client doesn't throttle the writer
visible: here, a fatal signal or a writeback error; at the final send,
integrity writeback (the eager-write gap below); and from 09/23, an
nfs_flush_nowait() context.

> +				nfs_pageio_clear_congested(&pgio);
> +				continue;
> +			}
> +			err = nfs_writepages_throttle(&pgio);
> +			if (err == -ERESTARTSYS)
> +				killed = true;
>  		}
>  		pgio.pg_error = 0;
>  		nfs_pageio_complete(&pgio);
> +		/*
> +		 * The last WRITE may have gone to a congested client too. In
> +		 * background writeback, wait for that here: otherwise a
> +		 * flusher working through small files, each sent in a single
> +		 * WRITE from here, would never wait. Integrity writeback goes
> +		 * on to wait for its own WRITEs, so don't make it wait for
> +		 * other files' as well. Nor wait if the final send failed,
> +		 * just as nfs_writepages_throttle() doesn't.
> +		 */
> +		if (pgio.pg_congested_clp && wbc->sync_mode == WB_SYNC_NONE &&
> +		    !killed && !pgio.pg_error &&
> +		    nfs_pageio_wait_congested(&pgio))
> +			killed = true;
> +		nfs_pageio_clear_congested(&pgio);

I think write=eager gets past the new limit here. nfs_file_write()
calls filemap_fdatawrite_range() over just the bytes it wrote, which
is WB_SYNC_ALL. For a write() of up to wsize, the request is still in
the descriptor when writeback_iter() runs out, so it goes out from the
final nfs_pageio_complete(). pg_congested_clp then gets set, but this
check is WB_SYNC_NONE only, so the writer returns without waiting.
"Integrity writeback goes on to wait for its own WRITEs" holds for
fsync/close, but not here: the eager caller doesn't wait at all.

I applied the series to v7.4-rc6 (it applied cleanly) and ran buffered
writers with nconnect=16, write=eager and nfs_congestion_kb=262144:

  - NFSv4.1 flexfiles, 16 threads x 4 GiB, 1 MiB seq: up to 49.8 GB
    under writeback, WRITE queue time 1.7 s per op, close() p50 3.7 s
    (3.5 s without the series). The DS accepted 1 MiB WRITEs, so each
    write() was a single RPC: 65,536 WRITEs for 64 GiB.
  - NFSv4.1 flexfiles, 96 threads, 64 KiB random: ~1.8 GB in writeback
    throughout, about 7x nfs_congestion_kb.
  - knfsd export rate-limited to ~470 MB/s (no pNFS), 16 threads x
    1 GiB, 1 MiB seq: writeback grew steadily to 15.9 GB, WRITE queue
    time 5.0 s.

At scale, this shows up as close() waiting behind tens of GB of other
files' WRITEs, sometimes for over 120 s.

Two ways I can see to close it. One is to throttle in the eager path
of nfs_file_write() after filemap_fdatawrite_range(); nfs_end_io_write()
has already run there, so no inode locks are held. The other is to
mark eager flushes on the wbc and let them take this wait as well. A
local version of the first, on the old per-folio counter, kept close()
under ~1.5 s at ~470 MB/s and above, with goodput within ~1%. Against
a 12 MB/s server close() still took ~20 s, since 256 MB is about 20 s
of WRITEs there.

-- 
Tim Menninger <tmenninger@everpuredata.com>
