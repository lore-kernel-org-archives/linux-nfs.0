Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231399;
	b=RkRRbh1QXru9/d75vkO1/TzF5ZNSokLf5fIxmD71gSrn6SAuikzHEqpnQECWdzASvuQU
	 TXb7VOMijGKPZfWX609SAc/fWDictgkprThcxtQR/URqLIZhqAfDP6AeXPTNn/bCN12Tp
	 oOpxVaWJi0kYwqM+/2CSQxIjsQ6Jcc+Wt0ADK0NcFAnoZrAJ+d5XMbYwyvu7tCq1eWDOx
	 d9JkuwS5dEbe2ulb7eMZBXzUASpRNzfo71IklN73+PoqL+hiJZqhYEbWG05YnwSk1TvGy
	 z7MQvdfpsJy6CFlSQJnZjdCJRd44rYrlX7+P7FBy8fHpPEsDVDB1IVeuyYbgSBTzNHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231399;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=vjbZuKPKsyo7zkImrEFfz6oR9zkT4+wZIZd3GDPF/YY=;
	b=av1tuB7GDVFUftGCf3OI2Sb3CjnIVPjTZSAsoJ6LiHOKoZ4Bl/u/fPvX5QmyjjNAN4s2
	 biobLKPu1RtO0QI/QIKrTfiEihOfggh3l40s2JEptItBa6YF5+zBavzChaGRCUuwoe/np
	 nu/fm/y7VF717wBZVKPQ3MtdTKKDpbir2jbstaf0fNkUuc/QfW/jScDgWZQYWJ+n4rlr9
	 XOVx4GrVIhjW42IvXaXxNab9hk/05318QvLBKiZFbe4qpQgYHXW+WXLeVuZeRYQvpc643
	 KlUweYgsJO0SjnshG4Th9dWs9eRnYyrJfWQXbS3Od686iXL7Y3MwgsW+A/sRz+2lkuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnYZLnZz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D1E606A338
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 06:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mnYZLnZz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 554081F01573
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 06:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231399;
	bh=vjbZuKPKsyo7zkImrEFfz6oR9zkT4+wZIZd3GDPF/YY=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mnYZLnZzEqlsCmI88P6TSAylYHji9tkyW5tl+1o7KLrVpH2LT5u/kA7+x3QEdWY+z
	 VfF99tsL7LHK79cW7j1+2uuShHt8MfBL5eO2gEXmYoP0XRwyk+7PigEKe+dI9p5Evu
	 97pVBk3LrGCGcThzkwNZTXrsb3pjRcgxT+nh2ymYLiinfhfpyJT7JeVPZTjrcgGe18
	 6IHCt04r5vEIDE7b1z2dfzCx96wIoKHhXyGnl8c82DZgq8ZiyA3g4MQjuYcU3bowJp
	 Qe2SQIer78zeljvxVq7sk5b0PLKKFLj70ks3BtEj8mP3pGq86ibf3qeBtQ3POCCxBD
	 QrQeNNPLYWloA==
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3b023d545d6so22488981fa.3
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:56:39 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGFSLTMCoEuksI5uJ/35KICNOK5yANsEi5p4ITLQedVveh9Bu/xKUWh0HZvCt/PoIUUUL+pd4Et6AE=@vger.kernel.org
X-Gm-Message-State: AB4q+uErx2r+dLFfw1PoTJDnkNWdZFWQgUaqhEEJrcGHMnTxiA+YPpNs
	A8882wvoYxozI1UABB4LRRXOvuZ0Vd9vhfkS3onKXCIpRjSKckgipdQpeBN2jdsguOMeeNmoLGs
	ukiSx054y+QycBDy2Zp/JsPKNP1KSFxM=
X-Received: by 2002:a05:6512:1049:b0:5c0:bcb:bcf9 with SMTP id
 2adb3069b0e04-5c51897d1a5mr1327073e87.50.1797231398067; Sun, 13 Dec 2026
 22:56:38 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117171958.2982801-1-dhowells@redhat.com> <20261117171958.2982801-15-dhowells@redhat.com>
In-Reply-To: <20261117171958.2982801-15-dhowells@redhat.com>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 07:56:25 +0100
X-Gmail-Original-Message-ID: <CAOuZWzwcs7=uDd2hMK_Pipp=oH1EKE1yyghjGn7b7pmiFN7Hgw@mail.gmail.com>
X-Gm-Features: Aa3M54pZbs1mrEql0wjK7g-6O_ks3XmvCCnSBeS5VnzVK2bAE3tOEq-L5kJ32uo
Message-ID: <CAOuZWzwcs7=uDd2hMK_Pipp=oH1EKE1yyghjGn7b7pmiFN7Hgw@mail.gmail.com>
Subject: Re: [PATCH v18 14/17] netfs: Switch folioq to bvecq
To: David Howells <dhowells@redhat.com>
Cc: Christian Brauner <christian@brauner.io>, Paulo Alcantara <pc@manguebit.org>, 
	Matthew Wilcox <willy@infradead.org>, Namjae Jeon <linkinjeon@kernel.org>, 
	Marc Dionne <marc.dionne@auristor.com>, Stefan Metzmacher <metze@samba.org>, 
	Eric Van Hensbergen <ericvh@kernel.org>, Dominique Martinet <asmadeus@codewreck.org>, 
	Ilya Dryomov <idryomov@gmail.com>, netfs@lists.linux.dev, linux-afs@lists.infradead.org, 
	linux-cifs@vger.kernel.org, linux-nfs@vger.kernel.org, 
	ceph-devel@vger.kernel.org, v9fs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Shyam Prasad N <sprasad@microsoft.com>, Tom Talpey <tom@talpey.com>, 
	Christoph Hellwig <hch@infradead.org>
Content-Type: text/plain; charset="UTF-8"

Hi David,

I ran the series (vfs-7.5.netfs, with both of Christian's folded
fixups) on top of the ceph-client testing branch, in a KASAN + lockdep
kernel against a vstart cluster.  14/17 needed a trivial context fixup
in read_retry.c there, as testing doesn't have Paulo's read_retry
fixes yet.  What I covered on CephFS:

 - kunit: bvecq 42/42, iov_iter 17/17.
 - Buffered reads and writes on 10 file sizes from 1 byte to 64 MiB +
   4097 (page and bvecq-node boundaries included): sequential read,
   random pread with FADV_RANDOM, random mmap reads (read_folio) and
   partial writes into uncached files (write_begin).  Mounted with
   default options, rsize=65536,rasize=8388608,
   rsize=16384,rasize=1048576 and sparseread.  All data matched.
 - fsx without mmap (20000 ops), fsx with mmap (~29000 ops; stopped by
   my timeout, as the OSDs in the VM are slow) and fsstress: no
   miscompare.
 - netfs read retry: ceph never asks for one by itself, so I made it
   return short reads for readahead in a test-only build and fed the
   retries through.  That exercised netfs_reset_iter() and
   subreq->bvecq_pin across bvecq nodes: 3888 retries without fscache
   and 1408 with it, with all data correct.
 - fscache (PG_private_2 copy-to-cache, then reads from the cache): no
   difference from the same tree without the series.
 - fscrypt (iov_iter_get_pages_alloc2() on ITER_BVECQ), with and
   without sparseread: all data correct.
 - failslab on kmalloc-512..4k in the reader: 10 bvecq_alloc_one()
   failures in rolling_buffer_bulk_load_from_ra(), no hung reads, no
   locked folios left behind, and the re-reads were correct.
 - The bq count in /proc/fs/netfs/stats was 0 after every umount, and
   there were no KASAN or WARN reports.  Lockdep switched itself off
   partway through (MAX_LOCKDEP_CHAIN_HLOCKS, hit from btrfs on the VM),
   so it didn't cover all of it.

Tested-by: Xiubo Li <xiubo.li@clyso.com> # CephFS

Thanks,
Xiubo
