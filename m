Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798066115;
	b=Wqos1jL9Uxmf3g8fYTyEJAvBgvPJLE7DnLr71Bgx9gjinnD7Xu/fEVWIEitgPmBSSGUY
	 LhZUua8Ln4zOx4EKrfTdHcWec4sEEAVP+gc5Kgji/DTA1Bh7HCLIZqGoQxxCKiUT6D/rk
	 QNtJfYXA/RTHeh5sNXepWBXuk41B1sKgQRzsauYkoTnpr/JSCgTWnIrzhTyVyCAlNq16F
	 esPaLwVe2W8Zh8ySz0hnzH5Eni11YLnXpI2xkEqL9ugLO9lKqNDlcWk0IpdMbp64dvPs8
	 QblZkd2rLLMKT2zCPV4hTaf198MSww8ZxdirtDu1DrFnwwufVhbuEDHrEiyVRVtymUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798066115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Date:
	 Message-ID:Subject:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=DXbHaIueU9vYG4/rw6tZP3w58LbeGHD/RBqioziFIl8=;
	b=B8asseF1QBVBALW8qPFf8QbKC8Jq29no8iLk/7xKL/2mDHVE2YQjq9QS3vj3iQGIJrXy
	 LSWZLPsAMNsObXwmXLwLK1xVBlHPLJLUrVy7FDrLx3xrSFrXD0bSZbpNoxlAlCUoqz0Tp
	 qn0TshWx3bpeA+KgGwAqw4i4/7C4psqxv2cHOw5nTq8rYexhgzJv9yLap7Ymzds17q7Fy
	 9mCmceNBr7CaTZdqX4gdMuq+syJ0LmJUUAB8Jni/ulUU/hTXvH2TonstiC73pAtKvMUla
	 Imz8fb+uL+FJxTUrhtkVnicum/TmnKK5f+fKqhamUHGkztyoCROC2jRw+AAJ/XISn0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=linux-foundation.org;
	spf=pass smtp.mailfrom=linuxfoundation.org;
	dkim=pass header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=PqlTnkWz;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0566C606A31F
	for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 22:48:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0566C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=linux-foundation.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linuxfoundation.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux-foundation.org header.i=@linux-foundation.org header.a=rsa-sha256 header.s=google header.b=PqlTnkWz
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f76f7542edso16230025ad.1
        for <linux-nfs@vger.kernel.org>; Wed, 23 Dec 2026 14:48:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linux-foundation.org; s=google; t=1798066113; x=1798670913; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:message-id:date:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=DXbHaIueU9vYG4/rw6tZP3w58LbeGHD/RBqioziFIl8=;
        b=PqlTnkWzlKWEDg5GMDjJMIr4V6yWhyhebmh+W7cNCgYRmHaj5DlWxS2X/JpjcnGV0r
         6HlTyKpOd2ymcv+Lv8u7/I7Zqn3dllsqsJ7hW36regESt4g+zz66EtZp9rridj3SSs0j
         DObQPJLd2rotE6duTVWV81Q3HKyFI/nc+rlsI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798066113; x=1798670913;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:subject:message-id:date:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DXbHaIueU9vYG4/rw6tZP3w58LbeGHD/RBqioziFIl8=;
        b=pC2Tlixey0Wrc3+3lkYKnllxFu80zoDmIYpI5n8C+ag1zq8KfsltioOCBuLKSZO51g
         vKZHk9avTZ3CKYLualnRZ7OJ5o9rKWtlBiP2H2pI/+gQoOywzi5Betfda8XhhwW15X2u
         nc8WpI6IqdFe0/XpDS2b99xD/PxKauo7zT/9dEvyUDXaoFVjHvpFa9wmdVXa+4NZE7MV
         mM702Qj8030ZG413BRthssZkW60AKi7jujAtt38MrAWiEhyMezzC7H0ZLKtivKKw2xax
         BJeLnJu80wxj3kCKFE3+FZ8Cp19Fh/irVu2SbFjPeRHBRW2Jta4tql/pfJWVJpH7qHak
         NSIw==
X-Gm-Message-State: AB4q+uGyxoK02rh72SZEglVyu6J47PzN/PdLUT/isxD7CbDTiIaWgdJc
	rSnqV/FPyu+U4uO+ktscYWZVLC7bJ59X09LpkE5V+4FugOeQuIiMNsGMRwMICMAeB0c=
X-Gm-Gg: AZFdTZfTBpdtx0i9F9go/KCMqyUl4Zz07m23bDkW110wZWvH3NZKxcmKgG05O9VGcGb
	HmdcVb2q2jugs5zwIDJGLavhU3gAqA+Lkj8nrPFk9DFxFEqzkMO+A+/YKRyE4VvCnlGG8ldBegg
	F624jnA82i7PaA4R9bPhX8c/csyBI+3vud12HeQ533LYZwWtD6kLw+hj6KaOAoHhipJubvGFu8C
	J4JT14clkUBcZI80bhr60imevcb6/8euI9SBrE3AbSn+vDb9hrFHDtjI0bSQV5WsmH9Rcg2d9Il
	hdVPhS6wZtgWqFCRu9PMUN7j/hioVCjL3IRaVBLjC9QDMUnfQ/vb7UgtFN15CI/qc28+HDTsQbr
	ZA7sD5BnJYxlnhusKvAP09W0sbwNHc4eJKryRQ9lMJdO8rbyRBLoTeM0/8rNIdaC3q2WlgzmWtq
	u9rkhvxYhrvSKIGCI4QyUavEBLNadQr0xPDawHOGJlBlSR7BfarhzV9oSfsTQVql3iTD1SLfYaG
	4u973wqboOswIO1PZ39eAsVpC/EmNUtcpXpSx1Xs9z5ea1Pb0WTzRGiyS2xypnB8OQwWCcmC9jn
	/6PRqdoZdTQodKnvQTeeJj4qs9/lMNwQJPswfTAJpD1OjRnS3niD6w6TYFfYojM3ImtZENb666M
	07aX9Tm1LPaK8R7b+IrRElklN21U=
X-Received: by 2002:a17:90a:6096:b0:3bb:bdc2:58c0 with SMTP id 98e67ed59e1d1-3bbbdc25906mr3289644a91.34.1798066113160;
        Wed, 23 Dec 2026 14:48:33 -0800 (PST)
Received: from localhost (c-71-236-167-169.hsd1.or.comcast.net. [71.236.167.169])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9c27e43c6sm23404257a91.12.2026.12.23.14.48.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 14:48:31 -0800 (PST)
From: Linus Torvalds <torvalds@linux-foundation.org>
To: Trond Myklebust <trondmy@kernel.org>, Anna Schumaker <anna@kernel.org>, Chuck Lever <cel@kernel.org>, Tim Menninger <tmenninger@everpuredata.com>
Cc: Linux NFS mailing list <linux-nfs@vger.kernel.org>, Linux Kernel Mailing List <linux-kernel@vger.kernel.org>
Date: Wed, 23 Dec 2026 14:48:15 -0800
Message-ID: <gmail-patch-my0q4mnq.r44ax03t45gu@linux-foundation.org>
Subject: Re: [GIT PULL] Please pull NFS client changes for Linux 7.5
In-Reply-To: <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
References: <3899eef826fc3c1717c5ba1c961c8b4db654aa65.camel@kernel.org> <CAHk-=wi7UjOGpZo25=pBqwdT2bZmHk7j9AJ-eD7ehuCZZ-zbHg@mail.gmail.com>
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit



On Wed, 23 Dec 2026 at 12:38, Linus Torvalds <torvalds@linux-foundation.org> wrote:
>
> And my trusty little helper noticed something I never would have [..]

So while testing this (which I *also* would never have done without the
ability to just say "test this" to an LLM) Opus found a livelock that
was unrelated. 

And I asked for a root cause.  This is it. 

NOTE NOTE NOTE! I have signed off on this, because it looks believable. 
But I don't know pNFS from a hole in the ground.  Somebody who actually
knows this code needs to look at it.  Unlike the merge resolution with
the obvious locking issue, this is way above my pay grade.

So I'm not committing this, I'm just sending it on as a "this looks
real, but I don't know the code".

You can go "I'm already on the Christmas vacation you told me to take"
and ignore it - or just tell me to commit it and take the blame and stop
bothering you. 

Or go "yeah, that looks real" and take it into one of your trees.

           Linus

---

Subject: [PATCH] pNFS: Don't queue lsegs from an old layout stateid for return

An lseg with I/O in flight stays on plh_segs when its layout stateid is
invalidated, and can still be there when a LAYOUTGET has installed a new
one.  If it is then marked NFS_LSEG_LAYOUTRETURN, the final put moves it
to plh_return_segs, to be returned with a stateid it was never part of.

pls_seq only means something together with the stateid it came from.  The
old lseg typically has a higher pls_seq than the new stateid's seqid, so
when the LAYOUTRETURN completes, pnfs_free_returned_lsegs() skips it as
"newer", and pnfs_reset_return_info() requests another return.  The
server has nothing left to return, so the seqid never advances.  And
nobody gets to send a LAYOUTGET, because everybody in
pnfs_update_layout() is waiting for the return to finish.

The result is a livelock: thousands of successful LAYOUTRETURNs a second,
and all I/O to the file stuck behind them.  Seen with flexfiles over
loopback, with the DS failing some of the I/O with EACCES.

Remember the whole stateid in the lseg, and only queue the lseg if it
belongs to the current one.  Otherwise just free it, as we already do
when the layout is invalid.  The flexfiles DS errors are not lost, they
are on the layout header, not on the lseg.

Before the commit below, the stale lseg was queued too, but nothing
requested another return for it.

Fixes: 6d6d7f91cc8c ("NFSv4/pnfs: Reset the layout state after a layoutreturn")
Signed-off-by: Linus Torvalds <torvalds@linux-foundation.org>
---
 fs/nfs/nfs4trace.h |    9 ++++++---
 fs/nfs/pnfs.c      |   13 +++++++++----
 fs/nfs/pnfs.h      |    2 +-
 3 files changed, 16 insertions(+), 8 deletions(-)

diff --git a/fs/nfs/nfs4trace.h b/fs/nfs/nfs4trace.h
index 6b8b920bb4f7..945417fdc3a3 100644
--- a/fs/nfs/nfs4trace.h
+++ b/fs/nfs/nfs4trace.h
@@ -1724,7 +1724,8 @@ DECLARE_EVENT_CLASS(nfs4_read_event,
 				be32_to_cpu(state->stateid.seqid);
 			__entry->stateid_hash =
 				nfs_stateid_hash(&state->stateid);
-			__entry->layoutstateid_seq = lseg ? lseg->pls_seq : 0;
+			__entry->layoutstateid_seq = lseg ?
+				be32_to_cpu(lseg->pls_stateid.seqid) : 0;
 			__entry->layoutstateid_hash =
 				NFS4_LSEG_LAYOUT_STATEID_HASH(lseg);
 		),
@@ -1796,7 +1797,8 @@ DECLARE_EVENT_CLASS(nfs4_write_event,
 				be32_to_cpu(state->stateid.seqid);
 			__entry->stateid_hash =
 				nfs_stateid_hash(&state->stateid);
-			__entry->layoutstateid_seq = lseg ? lseg->pls_seq : 0;
+			__entry->layoutstateid_seq = lseg ?
+				be32_to_cpu(lseg->pls_stateid.seqid) : 0;
 			__entry->layoutstateid_hash =
 				NFS4_LSEG_LAYOUT_STATEID_HASH(lseg);
 		),
@@ -1859,7 +1861,8 @@ DECLARE_EVENT_CLASS(nfs4_commit_event,
 			__entry->offset = data->args.offset;
 			__entry->count = data->args.count;
 			__entry->error = error < 0 ? -error : 0;
-			__entry->layoutstateid_seq = lseg ? lseg->pls_seq : 0;
+			__entry->layoutstateid_seq = lseg ?
+				be32_to_cpu(lseg->pls_stateid.seqid) : 0;
 			__entry->layoutstateid_hash =
 				NFS4_LSEG_LAYOUT_STATEID_HASH(lseg);
 		),
diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
index 2d155ed75772..2fcdb653a1b8 100644
--- a/fs/nfs/pnfs.c
+++ b/fs/nfs/pnfs.c
@@ -598,7 +598,7 @@ pnfs_init_lseg(struct pnfs_layout_hdr *lo, struct pnfs_layout_segment *lseg,
 	set_bit(NFS_LSEG_VALID, &lseg->pls_flags);
 	lseg->pls_layout = lo;
 	lseg->pls_range = *range;
-	lseg->pls_seq = be32_to_cpu(stateid->seqid);
+	nfs4_stateid_copy(&lseg->pls_stateid, stateid);
 }
 
 static void pnfs_free_lseg(struct pnfs_layout_segment *lseg)
@@ -632,8 +632,13 @@ static bool
 pnfs_cache_lseg_for_layoutreturn(struct pnfs_layout_hdr *lo,
 		struct pnfs_layout_segment *lseg)
 {
+	/*
+	 * An lseg from an earlier layout stateid can't be returned with this
+	 * one: its seqid never matches, and we'd retry the return forever.
+	 */
 	if (test_and_clear_bit(NFS_LSEG_LAYOUTRETURN, &lseg->pls_flags) &&
-	    pnfs_layout_is_valid(lo)) {
+	    pnfs_layout_is_valid(lo) &&
+	    nfs4_stateid_match_other(&lseg->pls_stateid, &lo->plh_stateid)) {
 		pnfs_set_plh_return_info(lo, lseg->pls_range.iomode, 0);
 		list_move_tail(&lseg->pls_list, &lo->plh_return_segs);
 		return true;
@@ -731,7 +736,7 @@ pnfs_match_lseg_recall(const struct pnfs_layout_segment *lseg,
 		const struct pnfs_layout_range *recall_range,
 		u32 seq)
 {
-	if (seq != 0 && pnfs_seqid_is_newer(lseg->pls_seq, seq))
+	if (seq != 0 && pnfs_seqid_is_newer(be32_to_cpu(lseg->pls_stateid.seqid), seq))
 		return false;
 	if (recall_range == NULL)
 		return true;
@@ -771,7 +776,7 @@ pnfs_mark_matching_lsegs_invalid(struct pnfs_layout_hdr *lo,
 		if (pnfs_match_lseg_recall(lseg, recall_range, seq)) {
 			dprintk("%s: freeing lseg %p iomode %d seq %u "
 				"offset %llu length %llu\n", __func__,
-				lseg, lseg->pls_range.iomode, lseg->pls_seq,
+				lseg, lseg->pls_range.iomode, be32_to_cpu(lseg->pls_stateid.seqid),
 				lseg->pls_range.offset, lseg->pls_range.length);
 			if (mark_lseg_invalid(lseg, tmp_list))
 				continue;
diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
index bbe56b682dc0..8a720fd6c842 100644
--- a/fs/nfs/pnfs.h
+++ b/fs/nfs/pnfs.h
@@ -77,7 +77,7 @@ struct pnfs_layout_segment {
 	struct list_head pls_commits;
 	struct pnfs_layout_range pls_range;
 	refcount_t pls_refcount;
-	u32 pls_seq;
+	nfs4_stateid pls_stateid;	/* from the LAYOUTGET reply */
 	unsigned long pls_flags;
 	struct pnfs_layout_hdr *pls_layout;
 };
