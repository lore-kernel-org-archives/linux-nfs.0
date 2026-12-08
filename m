Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745620;
	b=Ps51R9B1fVW6IZAOc4L67Sq/Hx5M/9HRClNrISeGV/VDSzcp2xXIEJmwa9SIItfcY26V
	 q/MVaonXbq5MX1i7/uNe0BbxvuqNEfcWhb2uFZbAwo3dJuX2flpsrmrH0ywueQNAxd4oe
	 Aa4gpMsFH0heS554R+qMaVm2g58HTj13NJHdexFkdxY5JSsyJIPh52YtE+gq7UGUumKEC
	 iRj4b5MTaV42YjatiOL4okSrsqtBUrawikWLIxCxI7NYLGk+RbswT90CT/cDRCA3BZZDg
	 g6SGcqc2gc+FTd1Mh2ihaFaToO9wptTboYKrewDjZPgEMXyF537TLMaTQvnXsUu+xeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h6o8kXkn//9ldSCwahXRMxpPuUh6+PdX4HWkPcN6d30=;
	b=c8aB62cX0AOoP4PIWN52cEqFOw6nxHsTBGo8EeCD5ZXxyBKZ/rYd8/Surljz3H0ILMrr
	 cohzMtkUIk8ajc3MQPGhrvOCtYbpb3Nkp7xtHJP3wKFNl7UbIr7at36hPWvmWoh0pjCfF
	 c1XNh6RJTCOugAdvwnKpVWp2xWPHBMYyxWyYeQDReR0yIhKM2S/HsYkqUfOxzhBptB8Qs
	 Pg9VQvAZ4GbV9ikroVQP847P1bBMRWmdmUe2YfvXn9WOVwOqhRFq3FDI9GN63fvVL/8c4
	 vPoxRULQL8JVzXuCpA+X2zmeGOKrQiFYlBn0sHmRv+IQnmf4DRyXhEmtH728z3EnDdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=hammerspace.com;
	spf=pass smtp.mailfrom=hammerspace.com;
	dkim=pass header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=h2v5j0jK;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5672A606A33A
	for <linux-nfs@vger.kernel.org>; Tue,  8 Dec 2026 16:00:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5672A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hammerspace.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=hammerspace.com header.i=@hammerspace.com header.a=rsa-sha256 header.s=google header.b=h2v5j0jK
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-55650fe1f0dso2537780b6e.2
        for <linux-nfs@vger.kernel.org>; Tue, 08 Dec 2026 08:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=hammerspace.com; s=google; t=1796745619; x=1797350419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h6o8kXkn//9ldSCwahXRMxpPuUh6+PdX4HWkPcN6d30=;
        b=h2v5j0jKoB23Pqi16DVemTje2gT1MbIhfgOexPKU+JRaA8kgnU35vwycwbxzVfrK2K
         qChlxjxgrjTIi/vqfZzg5tbnwVqokfx/xzjpnTWKafrtO3PQ4vIfngPRSffY07g9Nbn8
         uYNvNBxs7iMPyA0RE5M4oNuFp2MfMQ4jTHnrN/SYgs3sQKrowbVRS/TU42Vezq/sD2UF
         zx8YkTUIF/k/cjzxjXLkKxVFWLtF90MW8cLcLHVWWCsvFlUR9QW7temF7nZ2pAtVn7qW
         QWolsMwmG1H/DdrUNej1zG/IzWKvJWFcRfWaFZc4ZdfdtQDYP6rX0jg9GMh5d7qhAIyP
         36pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796745619; x=1797350419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h6o8kXkn//9ldSCwahXRMxpPuUh6+PdX4HWkPcN6d30=;
        b=A4719O/gVMEAvDBCLMAin8KN9UuJqq0mUz1yXa5ozMB+k+2bTUFwZzMsGk3wV8z8S7
         V3d/SPIm/ShvCUd3ROMIp2kQ1sd7MtHuY5UFGUIZ/u60aO6OmnUUuyR5mpfEn7Mh0hzr
         UZ2AQy5Vw20/+fA3SRQcCEsLXvrjUXdukbuxCPXNtsiGDFWMZKWUGEftR5mEYgIs+OD4
         VvAKmo0NoaVkCgIP5wWycHzQM0QiRU9QdJG9GjQYMCJcqAsxA9804Fr5zyhbqRvD3dhR
         q0SYmfhwxU3xEbun7XcHVjTwj9yD997QQwI2hhhBVmKZjrtJJ7qwu4aHGYeVsEkVrdAw
         s4+A==
X-Forwarded-Encrypted: i=1; AL+hErHcRPIkSu06Y5YBItiCQiZnCvv4wxCu8tROGyS+HxVFUUfOugVzbFsoma/jtLhEayLjrHRJlw0T6UQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z9PqonsBhsTu+o9LyBCrMRjdy21so8zz0kmlqHwDqNtX4BIiQVr
	iS+ed8z90gguNrG4irK8WcOFvAmI/GkTwGSqiPXb+44NNpjuYPCvJQKqFSBSES5HIgg=
X-Gm-Gg: AZFdTZeVCZMasJmH1wWkK51N8Oq324cavmTrWcglVgxTthkB4QepNVWMBXxpfFb3nCp
	yV+xXpfAJ9IkMHwDdE2YqLU0kEo2t5Z6KPr0ZEgEDLPaqAxn6vC599XN0Hn5teWt8DIF7/6waAQ
	MiakFkzc7guxUny5KA7wKdoQQgQzRiTskjcp//soACxIsuso5HQ16C/KsYCmyM7WGJbThTCghwD
	D1z1AwyU5Za0eMvHCSAz8Ulw2IF2Ll43YiUNuPTzNHkFmoSXu1p2KOiqtYleCQgSqSzDoh6dwv6
	agztabocCzINdB/ffP+6H573WVxHF1agGPZToJGeOiFvggvPpejxPyOggNKlpscdm3+M3kwXkql
	b/GduzlWfFcRNxOi9SAHFuFdstzSCL0H9hRuTevkM/hjyvzgppVaICH2EYXIhn0DpVv7cfZ8/07
	hQBEnMPasqLi5X/6UxJXAkAvzdR/S/PHD7tQzJNEiW8WiRioyiBzQrCeGSQWiwAgxJsGPt8gy/X
	Rc3lrQC6ZWmz4LcvS1n1T8QoFlxv9qfrVpJ4IlovBh7D/u0QvSHznhxjpj3qlvmpRRg6GNfEHN9
	nadYUeRQWUppwY5LB5Wf7fQXPYvWOgSkmJJnd9TG+2jxCRra6qpppDTEquqzywlcth/r/PcQ
X-Received: by 2002:a05:6808:508a:b0:571:d998:332a with SMTP id 5614622812f47-57f20849a2amr13069514b6e.47.1796745619119;
        Tue, 08 Dec 2026 08:00:19 -0800 (PST)
Received: from bcodding.csb.hammerspace.com ([66.97.168.37])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f1f758f48sm10125203b6e.17.2026.12.08.08.00.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 08:00:18 -0800 (PST)
From: Benjamin Coddington <ben.coddington@hammerspace.com>
To: Trond Myklebust <trondmy@kernel.org>,
	Anna Schumaker <anna@kernel.org>,
	Mike Snitzer <snitzer@kernel.org>
Cc: Olga Kornievskaia <okorniev@redhat.com>,
	linux-nfs@vger.kernel.org
Subject: Re: [PATCH v6 00/14] pNFS: layout recalls and writes that have to be resent
Date: Tue,  8 Dec 2026 11:00:17 -0500
Message-ID: <20261208160017.618750-1-ben.coddington@hammerspace.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796732784.git.bcodding@hammerspace.com>
References: <cover.1796732784.git.bcodding@hammerspace.com>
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

From: Benjamin Coddington <bcodding@hammerspace.com>

The sashiko review of 6/14 describes a deadlock between pg_init and write
completion.  I can reproduce it with a test delay, on this series and on
Trond's testing branch at 3e1999173432 without it.  I don't plan a v7 for
it.  This is what I found and what I think the options are.

The cycle:

 - __nfs_pageio_add_request() calls pg_init with the page group's head
   lock held.  When the descriptor's layout segment has been invalidated,
   pg_init calls pnfs_update_layout(), which sends LAYOUTGET and retries
   NFS4ERR_RECALLCONFLICT for as long as the server returns it.

 - The recall that invalidated the segment found it in use, so the
   LAYOUTRETURN is sent when the last reference is put.  The server
   answers LAYOUTGET with NFS4ERR_RECALLCONFLICT until then.

 - nfs_write_completion() takes the head lock for every request, in
   nfs_page_end_writeback(), before hdr->release() puts the write's
   segment reference.

So it takes one request of a page group in flight on a segment, another
request of the same group in pg_init, and a recall of that segment between
the send and the pg_init.  I know of two ways to have a group member in
flight at that point:

 - A request that crosses the wsize boundary is split.  The first part is
   sent by the nfs_pageio_doio() in the same loop, and pg_init for the
   rest runs under the head lock.  This needs no error.

 - nfs_pageio_complete() has sent mirror 0, and another mirror fails in
   ff_layout_write_pagelist() with PNFS_TRY_AGAIN and is recoalesced.
   The testing branch has this for FF_FLAGS_NO_IO_THRU_MDS layouts and
   when another DS is available.  6/14 extends it to every mirrored
   layout, which is what the review points at.

To reproduce the first one I wrote 2 MiB at offset 100 and called fsync,
with LOCALIO off, packets to the DS dropped so that the first WRITE stayed
in flight, and a test-only 5 second sleep between that send and the next
pg_init.  A file recall went out during the sleep, and the DS was
reachable again once the writer was in pg_init.  Twelve seconds later, on
both kernels:

  writer:
    nfs4_handle_exception
    nfs4_proc_layoutget
    pnfs_update_layout
    ff_layout_pg_init_write
    __nfs_pageio_add_request
    nfs_pageio_add_request
    nfs_do_writepage
    nfs_writepages
    ...
    nfs_file_fsync

  nfsiod:
    nfs_page_set_headlock
    nfs_page_group_sync_on_bit
    nfs_write_completion
    nfs_pgio_release
    pnfs_generic_rw_release
    ff_layout_write_release
    rpc_free_task

LAYOUTGET had been answered with NFS4ERR_RECALLCONFLICT eight times and no
LAYOUTRETURN had been sent.  Killing the writer ended it: the LAYOUTRETURN
went out, the recall completed, and the data was correct.  I didn't try it
with the flusher as the writer, which can't be killed.  Without the sleep
and the dropped packets the window is the time between a send and the next
pg_init, and my recall tests have not hung there.

Read completion takes the head lock in nfs_readpage_release() too, so I
expect a split read to behave the same way.  I haven't tested that.

Fixes I can see:

1. pg_init doesn't wait for a layout.  If pnfs_update_layout() can't get a
   segment without waiting for a return or a recall, pg_init fails with
   -EAGAIN and the wait happens in the caller, after the head lock is
   dropped.  The callers handle -EAGAIN from pg_init today:
   nfs_writepages() redirties and goes round again, 13/14 has
   nfs_wb_folio() wait and resend, and the O_DIRECT write requeues.
   nfs_writepages() would need to wait between passes, which 1/4 of the
   FF_FLAGS_NO_IO_THRU_MDS series adds.  The read side needs the same
   treatment.

2. Drop the head lock around pg_init.  pg_init doesn't walk the group, but
   __nfs_pageio_add_request() relies on the lock between the subrequests
   it creates, so this needs a look at what can change in the group while
   it is unlocked.

3. Put the segment reference in completion before the head lock is needed:
   mark the requests for commit, drop hdr->lseg, then end writeback.  That
   removes the cycle for writes and leaves pg_init waiting with the lock
   held for whatever else a LAYOUTGET can wait on.

4. Bound the NFS4ERR_RECALLCONFLICT retry in pnfs_update_layout(), as it
   is for -EBUSY.  That ends the hang after two lease periods and doesn't
   remove it.

I lean toward 1.  It is where the rest of this series has gone: the
submitter gives up what it holds and waits outside.  I'd like to hear
which of these you'd take before I write it.

Ben
