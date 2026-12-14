Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797231310;
	b=ak4OSKCEDmUQ2LU3SjYOAM4JUJ5tZ8l2S1WmtEVCYrDPiUV1bn5x4lDMbStEdzEtWPCd
	 sWnsTTTDzxvC242BcFlo9Ecc/PuSnt4FkeYP5WuQvwi7EN4kyJR4bfk7I+T05+FC9PeAP
	 LUO+Ls3Dqvsiid/+biiljDd1dh7HHBsTPeHdPNvjNVSMFyjolQkBWm0jW/ZnR9XgFZJhh
	 Yf1k5FQ32UH4gtvmMT33Y50kX2Ul5SfTrj1uUFNeLPX4ui22ZBKGr2+f7NhO2/yjNXHTX
	 SMilUzGYwacsHH+n6DGmoJovMVZJ4KjcY2SHH2JJXzgnSy+T0bRX6xSDqv1AsWBN5VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797231310;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=xaD5jLIctZ4olOJuTL/yD3LQBt4vGpHEhaLj1ae+Woc=;
	b=12eDiuqL4ered6NX7mwk0oKjXXE1jd1mF7AdKqAHtFfwWskfsKy3Jmrdu+5gAxnXR7OH
	 zw+CCkUS/1fR3UfTtkp4ghJwpBgK4W0kwsevffg1w+ix43+54gL+awPt8f8aV4l4hdFBn
	 RfJWOPdgtIH3tkcBybgApLRd8vwEA3cn2eimgP4lB01EMUWvUwRPCKN2p0fHo3fH8BX4K
	 HRzJuQuYtwAtlt56UJcGVzDXu6uRpCYMhnTIMoqEHBaZajMxnQPxUGO4SAAqowrgVVLi/
	 rKXbbFOXOdchwuIyZNe0o6rtRLq0zw6UdtmVHcaW9F7Hlk5u35MJXSeH0oFEplAuIVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZwXUQPO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A99C606A33A
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 06:55:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZwXUQPO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BB0E1F01572
	for <linux-nfs@vger.kernel.org>; Mon, 14 Dec 2026 06:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797231309;
	bh=xaD5jLIctZ4olOJuTL/yD3LQBt4vGpHEhaLj1ae+Woc=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=RZwXUQPO63y3xFx09NvWaxlmu+gO4yVeXA5lBKuE1DD8CJeZX9UqOsrE9m8NQ76Mt
	 Anoi/5SNfSgUJrpe8q3Xp0rwC8rFPCNyN6G00nXnQoaePTQaDcYfxdAaR8ZNofVxfb
	 m94uLITwo1VrSFKQSbKKL21oGPlqLklVhEfJT3i6xFMDjGxhKpmsfTepxpeeyGKj42
	 p5w0tsfVi32cfeOa3wKUTpgBMZtbTuqFVoc0+H0JT1iSoPpJg8Eu1JsfEnKgDKBtEi
	 magl+qnWmFljnv3MgUPDXhiipQPuPmCGu5HBV8jGtqH2IywRjIvavsYXBADCJV7nfL
	 tIDoeCZLr4GvA==
Received: by mail-lj1-f176.google.com with SMTP id 38308e7fff4ca-3b00804c30aso25656721fa.1
        for <linux-nfs@vger.kernel.org>; Sun, 13 Dec 2026 22:55:09 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHRUF/7CkSq6ickeTAauP+lgO+pDZV7TUsl3adi00INt/gQ0At3tqBjFGifV7XlSIaFc700zv9od5I=@vger.kernel.org
X-Gm-Message-State: AB4q+uGQJADnv0Iy4pUFG8YJ0AbcTaiPcGZUZre18H7xW8nvpIX4s8sF
	DY0niI0WXJpEnf/KNvaJZdZDD/6PXxtttQeOipyBGO2dtsM0efsK7rO2xxe/A2Za0HTHn0D+Ezu
	16vV/FVOWbimMCeUpAiev3IuMHOhEveQ=
X-Received: by 2002:a05:6512:39d1:b0:5c3:a142:baa5 with SMTP id
 2adb3069b0e04-5c5128e0bf3mr1044876e87.15.1797231308222; Sun, 13 Dec 2026
 22:55:08 -0800 (PST)
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117171958.2982801-1-dhowells@redhat.com> <20261117171958.2982801-5-dhowells@redhat.com>
In-Reply-To: <20261117171958.2982801-5-dhowells@redhat.com>
From: Xiubo Li <xiubli@kernel.org>
Date: Mon, 14 Dec 2026 07:54:56 +0100
X-Gmail-Original-Message-ID: <CAOuZWzw0nxbx+cTJx7KXAQf+fihcQqWU=jOWNyPguzaYOR62ew@mail.gmail.com>
X-Gm-Features: Aa3M54oeR-XXqpgV9GN8PiBuk1XkZDpGMbPqzmueh-Mw6rN-4T0tY88RUVldR70
Message-ID: <CAOuZWzw0nxbx+cTJx7KXAQf+fihcQqWU=jOWNyPguzaYOR62ew@mail.gmail.com>
Subject: Re: [PATCH v18 04/17] netfs: Add some tools for managing bvecq chains
To: David Howells <dhowells@redhat.com>
Cc: Christian Brauner <christian@brauner.io>, Paulo Alcantara <pc@manguebit.org>, 
	Matthew Wilcox <willy@infradead.org>, Namjae Jeon <linkinjeon@kernel.org>, 
	Marc Dionne <marc.dionne@auristor.com>, Stefan Metzmacher <metze@samba.org>, 
	Eric Van Hensbergen <ericvh@kernel.org>, Dominique Martinet <asmadeus@codewreck.org>, 
	Ilya Dryomov <idryomov@gmail.com>, netfs@lists.linux.dev, linux-afs@lists.infradead.org, 
	linux-cifs@vger.kernel.org, linux-nfs@vger.kernel.org, 
	ceph-devel@vger.kernel.org, v9fs@lists.linux.dev, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Christoph Hellwig <hch@infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:21:01PM +0100, Christian Brauner wrote:
> On Thu, Nov 19, 2026 at 11:49:19AM +0000, David Howells wrote:
> > If you pull this patch, can you apply the attached diff to it to fix so=
me
> > issues that Sashiko brought up[1]?
>
> Done. Folded into the patch on vfs-7.5.netfs now.

Hi David, Christian,

The fixup only covers half of Sashiko's "false OOM in bvecq_alloc_buffer2()
when pre_slots fills first node" report.  The discard check now uses got_pa=
ge,
but the false OOM itself is still there in vfs-7.5.netfs:

if (tail =3D=3D head) {
tail->nr_slots =3D pre_slots;
count -=3D pre_slots;
}
...
unused =3D tail->max_slots - tail->nr_slots;
...
want =3D min(count, unused);
got =3D alloc_pages_bulk(gfp, want, pages);
if (!got) {
*flags |=3D BVECQ_HIT_OOM;
goto pages_oom;
}

If the first node comes from the emergency pool (max_slots =3D=3D
BVECQ_POOL_SLOTS) and pre_slots =3D=3D BVECQ_POOL_SLOTS, which the
WARN_ON_ONCE() still allows, then unused =3D=3D 0, alloc_pages_bulk() is
asked for 0 pages and returns 0.  The function sets BVECQ_HIT_OOM,
got_page is still false, and it returns NULL, even though no page
allocation failed.

There is no caller passing pre_slots today, so nothing hits it yet.  I
checked it with a small test module that calls bvecq_alloc_buffer2()
with BVECQ_USE_REQ_POOL while failslab fails every kmalloc of the task,
so the first node comes from the pool:

  pre=3D28 size=3D8192           -> OK   nodes=3D2 slots=3D30 first.max=3D2=
9
  pre=3D29 size=3D8192           -> NULL
  pre=3D29 size=3D8192 SHORT_OKAY -> NULL
  pre=3D29 size=3D0              -> OK   nodes=3D1 slots=3D29

With failslab off (first node from kmalloc, max_slots 61), every case
is OK.  Moving on to the next node when the pre-slots have filled the
first one fixes it:

--- a/fs/netfs/bvecq.c
+++ b/fs/netfs/bvecq.c
@@ ... @@ struct bvecq *bvecq_alloc_buffer2(size_t size, unsigned int
pre_slots, gfp_t gfp,
  unused =3D tail->max_slots - tail->nr_slots;
+ if (!unused)
+ continue; /* The pre-slots filled the first node. */

  /* We can put pages[] at the tail of bv[] as the elements are

With that change, the two pre=3D29 size=3D8192 cases return nodes=3D2 slots=
=3D31
(the first node is full of pre-slots and the pages go into a second
node), the other cases are unchanged, and kunit_bvecq still passes
42/42.

Thanks,
Xiubo

David Howells <dhowells@redhat.com> =E4=BA=8E2026=E5=B9=B411=E6=9C=8817=E6=
=97=A5=E5=91=A8=E4=BA=8C 18:23=E5=86=99=E9=81=93=EF=BC=9A
>
> Provide a selection of tools for managing bvec queue chains and a memory
> pool for writeback to draw upon if needed.  The tools include the
> allocation, prepopulation and refcounting of bvecqs and bvecq chains.  Wh=
en
> a chain is being cleaned up, the memory segments will be appropriately
> disposed off according to the flags on each bvecq in that chain, allowing
> for mixed memory cleanup types.
>
> A pair of memory pools is provided for emergency allocation under low
> memory conditions.  The two pools are intended for use in different
> circumstances with different usage characteristics.  The request-level po=
ol
> will be used by netfslib requests to build a rolling buffer as it goes
> along, whereas the subrequest-level pool will be used by subrequests
> (e.g. cifs can use it to allocate an encryption buffer).  Separate pools
> are provided to avoid deadlocking between levels.
>
> The main use for this is to replace the use of both folio_queues and
> kvmalloc'd bio_vec arrays in netfslib and creating a structure that allow=
s
> network filesystems to easily build an entire message by gluing bits of
> protocol on either side of the bvecq chains and also glue chains together
> for sparse writes and compound operations.  This allows TCP-based
> transports to pass a message in a single sendmsg() call and avoid corking
> as this makes things more efficient.
>
> This will also be used to do things like creating an encryption buffer in
> cifs or a directory content buffer in afs.
>
> Note that these tools are placed in netfslib for the moment, but can be
> moved to lib/ later if any non-netfslib code starts to use them.  The
> iov_iter bits don't depend on these tools and must live in the core.
>
> Signed-off-by: David Howells <dhowells@redhat.com>
> Reviewed-by: Paulo Alcantara <pc@manguebit.org>
> cc: Matthew Wilcox <willy@infradead.org>
> cc: Christoph Hellwig <hch@infradead.org>
> cc: netfs@lists.linux.dev
> cc: linux-fsdevel@vger.kernel.org
> ---
>  fs/netfs/Makefile         |   1 +
>  fs/netfs/bvecq.c          | 414 ++++++++++++++++++++++++++++++++++++++
>  fs/netfs/internal.h       |   5 +
>  fs/netfs/main.c           |  46 ++++-
>  fs/netfs/objects.c        |   1 -
>  fs/netfs/rolling_buffer.c |   1 -
>  fs/netfs/stats.c          |   6 +-
>  include/linux/bvecq.h     | 145 +++++++++++++
>  include/linux/netfs.h     |   1 +
>  9 files changed, 616 insertions(+), 4 deletions(-)
>  create mode 100644 fs/netfs/bvecq.c
>
> diff --git a/fs/netfs/Makefile b/fs/netfs/Makefile
> index 54834cde7e56..b1ea4439c1bb 100644
> --- a/fs/netfs/Makefile
> +++ b/fs/netfs/Makefile
> @@ -3,6 +3,7 @@
>  netfs-y :=3D \
>         buffered_read.o \
>         buffered_write.o \
> +       bvecq.o \
>         direct_read.o \
>         direct_write.o \
>         iterator.o \
> diff --git a/fs/netfs/bvecq.c b/fs/netfs/bvecq.c
> new file mode 100644
> index 000000000000..8ac2dc235258
> --- /dev/null
> +++ b/fs/netfs/bvecq.c
> @@ -0,0 +1,414 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +/* Buffering helpers for bvec queues
> + *
> + * Copyright (C) 2026 Red Hat, Inc. All Rights Reserved.
> + * Written by David Howells (dhowells@redhat.com)
> + */
> +
> +#include <linux/bvecq.h>
> +#include <linux/semaphore.h>
> +#include "internal.h"
> +
> +void bvecq_dump(const struct bvecq *bq)
> +{
> +       int b =3D 0;
> +
> +       for (; bq; bq =3D bvecq_next(bq), b++) {
> +               pr_notice("BQ[%u] %u/%u\n", b, bq->nr_slots, bq->max_slot=
s);
> +               for (int s =3D 0; s < bq->nr_slots; s++) {
> +                       const struct bio_vec *bv =3D &bq->bv[s];
> +
> +                       if (!IS_ERR_OR_NULL(bv->bv_page))
> +                               pr_notice("BQ[%u:%02u] %10lx %04x %04x %u=
\n",
> +                                         b, s,
> +                                         page_to_pfn(bv->bv_page),
> +                                         bv->bv_offset, bv->bv_len,
> +                                         page_count(bv->bv_page));
> +                       else
> +                               pr_notice("BQ[%u:%02u] -          %04x %0=
4x\n",
> +                                         b, s, bv->bv_offset, bv->bv_len=
);
> +               }
> +       }
> +}
> +EXPORT_SYMBOL(bvecq_dump);
> +
> +/**
> + * bvecq_alloc_one - Allocate a single bvecq node with unpopulated slots
> + * @nr_slots: Number of slots to allocate
> + * @gfp: The allocation constraints.
> + * @flags: Pointer to the allocation flags
> + *
> + * Allocate a single bvecq node and initialise the header.  The allocati=
on is
> + * rounded up to the size of the smallest slab granule that will accommo=
date it
> + * and all the remaining space is set as an inline slot array with max_s=
lots
> + * set to the number of slots.  The slot array is not initialised.
> + *
> + * Note that the number of slots allocated is limited to USHRT_MAX.  If =
more
> + * than this are desired, a number of bvecqs should be chained.
> + *
> + * If *@flags includes %BVECQ_USE_REQ_POOL or %BVECQ_USE_SUBREQ_POOL, th=
en an
> + * emergency mempool may be used for allocation.  If it does allocate fr=
om such
> + * a pool, the maximum number of slots available will be BVECQ_POOL_SLOT=
S which
> + * may be less than requested.  Also, if once of these flags is set, the
> + * function will not fail - though it may have to wait (though if
> + * %BVECQ_SHORT_OKAY is set, it may return early but will have at least =
one
> + * bveq in the allocation).
> + *
> + * Further, in order to access an emergency pool, the function must take=
 a
> + * count from the semaphore that governs access to that pool.  When it h=
as
> + * access to the pool, %BVECQ_HOLD_POOL_SEM is set in *@flags and the se=
m is
> + * held - and access allowed - until explicitly dropped.  The pool has m=
ore
> + * objects than the sem has counts, which means that there are always mo=
re
> + * objects in the pool than processes trying to allocate from it - guara=
nteeing
> + * that at least some progress can be made.
> + *
> + * Return: The node pointer or NULL on allocation failure.  BVECQ_HIT_OO=
M is
> + * set in *flags if an allocation failure occurs.
> + */
> +struct bvecq *bvecq_alloc_one(size_t nr_slots, gfp_t gfp, unsigned int *=
flags)
> +{
> +       enum bvecq_pool from_pool =3D *flags & BVECQ__USE_POOL;
> +       struct bvecq *bq;
> +       size_t size;
> +
> +       /* Don't overrun ->max_slots or ->nr_slots. */
> +       if (nr_slots > BVECQ_MAX_INLINE_SLOTS)
> +               nr_slots =3D BVECQ_MAX_INLINE_SLOTS;
> +
> +       size =3D kmalloc_size_roundup(struct_size(bq, __bv, nr_slots));
> +       gfp &=3D ~(GFP_ZONEMASK | __GFP_THISNODE);
> +
> +       if (from_pool !=3D BVECQ_USE_NO_POOL) {
> +               struct semaphore *sem =3D &netfs_bvecq_pool_sem[from_pool=
];
> +               struct mempool *pool =3D &netfs_bvecq_pool[from_pool];
> +               gfp_t gfp_temp =3D gfp;
> +
> +               gfp_temp |=3D __GFP_NOMEMALLOC | __GFP_NORETRY | __GFP_NO=
WARN;
> +               gfp_temp &=3D ~(__GFP_DIRECT_RECLAIM | __GFP_IO);
> +
> +               if (size !=3D BVECQ_POOL_SIZE) {
> +                       bq =3D kmalloc(size, gfp_temp);
> +                       if (bq) {
> +                               from_pool =3D BVECQ_USE_NO_POOL;
> +                               goto success;
> +                       }
> +               } else {
> +                       bq =3D mempool_alloc_noreserve(pool, gfp_temp);
> +                       if (bq) {
> +                               goto success;
> +                       }
> +               }
> +               *flags |=3D BVECQ_HIT_OOM;
> +
> +               if (!(*flags & BVECQ_HOLD_POOL_SEM)) {
> +                       down(sem);
> +                       *flags |=3D BVECQ_HOLD_POOL_SEM;
> +               }
> +
> +               bq =3D mempool_alloc(pool, gfp);
> +               if (!bq)
> +                       return bq;
> +               size =3D BVECQ_POOL_SIZE;
> +       } else {
> +               bq =3D kmalloc(size, gfp);
> +               if (!bq) {
> +                       *flags |=3D BVECQ_HIT_OOM;
> +                       return bq;
> +               }
> +       }
> +
> +success:
> +       *bq =3D (struct bvecq) {
> +               .ref            =3D REFCOUNT_INIT(1),
> +               .bv             =3D bq->__bv,
> +               .inline_bv      =3D true,
> +               .max_slots      =3D min((size - sizeof(*bq)) / sizeof(bq-=
>__bv[0]),
> +                                     BVECQ_MAX_INLINE_SLOTS),
> +               .from_pool      =3D from_pool,
> +       };
> +       netfs_stat(&netfs_n_bvecq);
> +       return bq;
> +}
> +EXPORT_SYMBOL(bvecq_alloc_one);
> +
> +/**
> + * bvecq_alloc_chain - Allocate an unpopulated bvecq chain
> + * @nr_slots: Number of slots to allocate
> + * @gfp: The allocation constraints.
> + * @flags: Pointer to the allocation flags
> + *
> + * Allocate a chain of bvecq nodes providing at least the requested cumu=
lative
> + * number of slots.  Each node is a maximum of 4KiB in size.  If
> + * %BVECQ_SHORT_OKAY is set in *%flags, then the chain may be shortened =
on OOM.
> + *
> + * Return: The first node pointer or NULL on allocation failure.  BVECQ_=
HIT_OOM
> + * is set in *flags if an allocation failure occurs.
> + */
> +struct bvecq *bvecq_alloc_chain(size_t nr_slots, gfp_t gfp, unsigned int=
 *flags)
> +{
> +       struct bvecq *head =3D NULL, *tail =3D NULL;
> +
> +       _enter("%zu", nr_slots);
> +       *flags &=3D ~BVECQ_HIT_OOM;
> +
> +       for (;;) {
> +               struct bvecq *bq;
> +
> +               bq =3D bvecq_alloc_one(min(nr_slots, BVECQ_4KB_SLOTS), gf=
p, flags);
> +               if (!bq)
> +                       goto oom;
> +
> +               if (tail)
> +                       bvecq_append(tail, bq);
> +               else
> +                       head =3D bq;
> +               tail =3D bq;
> +               if (unlikely((*flags & BVECQ_HIT_OOM) && (*flags & BVECQ_=
SHORT_OKAY)) ||
> +                   tail->max_slots >=3D nr_slots)
> +                       break;
> +               nr_slots -=3D tail->max_slots;
> +       }
> +
> +       return head;
> +oom:
> +       bvecq_put(head);
> +       return NULL;
> +}
> +EXPORT_SYMBOL(bvecq_alloc_chain);
> +
> +/**
> + * bvecq_alloc_buffer2 - Allocate a bvecq chain and populate with buffer=
s
> + * @size: Target size of the buffer (can be 0 for an empty buffer)
> + * @pre_slots: Number of preamble slots to set aside
> + * @gfp: The allocation constraints
> + * @flags: Pointer to the allocation flags
> + *
> + * Allocate a chain of bvecq nodes and populate the slots with sufficien=
t pages
> + * to provide at least the requested amount of space, leaving the first
> + * @pre_slots slots unset.  The pre-slots must all fit into the first bv=
ecq.
> + * Note that any memory segments set in the pre_slots will be freed as
> + * specified by BVECQ_MEM_ALLOCED.
> + *
> + * The caller should assume that the pages allocated may be compound pag=
es
> + * larger than PAGE_SIZE and thus occupy fewer slots.  The pages have th=
eir
> + * refcounts set to 1 and can be passed to MSG_SPLICE_PAGES.
> + *
> + * Return: The first node pointer or NULL on allocation failure.  BVECQ_=
HIT_OOM
> + * is set in *flags if a bvecq chain allocation failure occurs.
> + */
> +struct bvecq *bvecq_alloc_buffer2(size_t size, unsigned int pre_slots, g=
fp_t gfp,
> +                                 unsigned int *flags)
> +{
> +       struct bvecq *head =3D NULL, *tail =3D NULL;
> +       size_t count =3D pre_slots + DIV_ROUND_UP(size, PAGE_SIZE);
> +
> +       _enter("%zx,%zx,%u", size, count, pre_slots);
> +
> +       *flags &=3D ~BVECQ_HIT_OOM;
> +       if (WARN_ON_ONCE(pre_slots > BVECQ_POOL_SLOTS))
> +               return NULL;
> +
> +       do {
> +               struct page **pages;
> +               size_t unused, want, got, slot;
> +
> +               if (!tail || bvecq_is_full(tail)) {
> +                       struct bvecq *bq;
> +
> +                       bq =3D bvecq_alloc_one(min(count, BVECQ_4KB_SLOTS=
), gfp, flags);
> +                       if (!bq)
> +                               goto oom;
> +
> +                       if (tail)
> +                               bvecq_append(tail, bq);
> +                       else
> +                               head =3D bq;
> +                       tail =3D bq;
> +
> +                       /* Need to clear pre slots and pages[], so just c=
lear all. */
> +                       memset(tail->bv, 0, tail->max_slots * sizeof(tail=
->bv[0]));
> +                       tail->mem_type =3D BVECQ_MEM_ALLOCED;
> +                       tail->nr_slots =3D pre_slots;
> +                       count -=3D pre_slots;
> +                       pre_slots =3D 0;
> +               }
> +
> +               if (!count)
> +                       break;
> +
> +               unused =3D tail->max_slots - tail->nr_slots;
> +
> +               /* We can put pages[] at the tail of bv[] as the elements=
 are
> +                * smaller and we won't overrun if the slots are filled i=
n
> +                * ascending order.
> +                */
> +               pages =3D (struct page **)&tail->bv[tail->max_slots];
> +               pages -=3D unused;
> +
> +               want =3D min(count, unused);
> +               got =3D alloc_pages_bulk(gfp, want, pages);
> +               if (!got) {
> +                       *flags |=3D BVECQ_HIT_OOM;
> +                       goto oom;
> +               }
> +
> +               slot =3D tail->nr_slots;
> +               for (int i =3D 0; i < got; i++)
> +                       bvec_set_page(&tail->bv[slot++], pages[i], PAGE_S=
IZE, 0);
> +
> +               bvecq_filled_to(tail, slot);
> +               count -=3D got;
> +
> +               if (unlikely(*flags & BVECQ_HIT_OOM) && (*flags & BVECQ_S=
HORT_OKAY))
> +                       break;
> +       } while (count > 0);
> +
> +out:
> +       return head;
> +oom:
> +       if (*flags & BVECQ_SHORT_OKAY)
> +               goto out;
> +       bvecq_put(head);
> +       return NULL;
> +}
> +EXPORT_SYMBOL(bvecq_alloc_buffer2);
> +
> +/*
> + * Free the page pointed to by a slot as necessary.
> + */
> +static void bvecq_free_slot(struct bvecq *bq, unsigned int slot)
> +{
> +       struct page *page =3D bq->bv[slot].bv_page;
> +
> +       if (!page)
> +               return;
> +
> +       switch (bq->mem_type) {
> +       case BVECQ_MEM_EXTERNAL:
> +               break;
> +       case BVECQ_MEM_PAGECACHE:
> +               put_page(page);
> +               break;
> +       case BVECQ_MEM_GUP:
> +               unpin_user_page(page);
> +               break;
> +       case BVECQ_MEM_ALLOCED:
> +               __free_pages(page, compound_order(page));
> +               break;
> +       default:
> +               WARN_ON_ONCE(1);
> +               break;
> +       }
> +}
> +
> +/**
> + * bvecq_put - Put a ref on a bvec queue
> + * @bq: The start of the folio queue to free
> + *
> + * Put the ref(s) on the nodes in a bvec queue, freeing up the node and =
the
> + * page fragments it points to as the refcounts become zero.
> + */
> +void bvecq_put(struct bvecq *bq)
> +{
> +       struct bvecq *next;
> +
> +       for (; bq; bq =3D next) {
> +               if (!refcount_dec_and_test(&bq->ref))
> +                       break;
> +               for (int slot =3D 0; slot < bq->nr_slots; slot++)
> +                       bvecq_free_slot(bq, slot);
> +               next =3D bq->next;
> +               netfs_stat_d(&netfs_n_bvecq);
> +
> +               if (bq->from_pool !=3D BVECQ_USE_NO_POOL)
> +                       mempool_free(bq, &netfs_bvecq_pool[bq->from_pool]=
);
> +               else
> +                       kfree(bq);
> +       }
> +}
> +EXPORT_SYMBOL(bvecq_put);
> +
> +/**
> + * bvecq_pool_unlock - Clean up emergency pool access
> + * @flags: Pointer to current allocation flag state
> + *
> + * Clean up the emergency pool access semaphore state as obtained by the
> + * bvecq_alloc_* functions.
> + */
> +void bvecq_pool_unlock(unsigned int *flags)
> +{
> +       if (*flags & BVECQ_HOLD_POOL_SEM) {
> +               up(&netfs_bvecq_pool_sem[*flags & BVECQ__USE_POOL]);
> +               *flags &=3D ~BVECQ_HOLD_POOL_SEM;
> +       }
> +}
> +EXPORT_SYMBOL(bvecq_pool_unlock);
> +
> +/**
> + * bvecq_expand_buffer - Allocate buffer space into a bvec queue
> + * @_buffer: Pointer to the bvecq chain to expand (may point to a NULL; =
updated).
> + * @_cur_size: Current size of the buffer (updated).
> + * @size: Target size of the buffer.
> + * @gfp: The allocation constraints.
> + *
> + * Append extra pages to a buffer to increase its capacity to the @size
> + * specified.  If the current tail has space, but is not of the
> + * BVECQ_MEM_ALLOCED memory type, a separate bvecq will be allocated to =
hold
> + * the new memory.
> + *
> + * Return: 0 on success or -ENOMEM on failure.  Note that in the case of
> + * failure, the buffer may have been partially expanded. In any event,
> + * *@_cur_size will be updated to the new buffer size.
> + */
> +int bvecq_expand_buffer(struct bvecq **_buffer, size_t *_cur_size, size_=
t size, gfp_t gfp)
> +{
> +       struct bvecq *tail =3D *_buffer;
> +       unsigned int alloc_flags =3D 0;
> +
> +       size =3D round_up(size, PAGE_SIZE);
> +       if (tail)
> +               while (tail->next)
> +                       tail =3D tail->next;
> +
> +       while (*_cur_size < size) {
> +               struct page *page;
> +               size_t need =3D size - *_cur_size;
> +               gfp_t gfp_add;
> +               int order =3D 0;
> +
> +               if (!tail || bvecq_is_full(tail) || tail->mem_type !=3D B=
VECQ_MEM_ALLOCED) {
> +                       struct bvecq *p;
> +
> +                       p =3D bvecq_alloc_one(BVECQ_POOL_SLOTS, gfp, &all=
oc_flags);
> +                       if (!p)
> +                               return -ENOMEM;
> +                       if (tail)
> +                               bvecq_append(tail, p);
> +                       else
> +                               *_buffer =3D p;
> +                       tail =3D p;
> +                       p->mem_type =3D BVECQ_MEM_ALLOCED;
> +               }
> +
> +               if (need > PAGE_SIZE)
> +                       order =3D umin(ilog2(need) - PAGE_SHIFT, MAX_PAGE=
CACHE_ORDER);
> +
> +               gfp_add =3D 0;
> +               if (order > 0)
> +                       gfp_add |=3D __GFP_NORETRY | __GFP_NOWARN;
> +               page =3D alloc_pages(gfp | __GFP_COMP | gfp_add, order);
> +               if (!page && order > 0) {
> +                       page =3D alloc_pages(gfp | __GFP_COMP, 0);
> +                       order =3D 0;
> +               }
> +               if (!page)
> +                       return -ENOMEM;
> +
> +               bvec_set_page(&tail->bv[tail->nr_slots], page, PAGE_SIZE =
<< order, 0);
> +               *_cur_size +=3D PAGE_SIZE << order;
> +               bvecq_filled_to(tail, tail->nr_slots + 1);
> +       }
> +
> +       return 0;
> +}
> +EXPORT_SYMBOL(bvecq_expand_buffer);
> diff --git a/fs/netfs/internal.h b/fs/netfs/internal.h
> index 6b583152132f..10688314660f 100644
> --- a/fs/netfs/internal.h
> +++ b/fs/netfs/internal.h
> @@ -11,6 +11,8 @@
>  #include <linux/netfs.h>
>  #include <linux/fscache.h>
>  #include <linux/fscache-cache.h>
> +#include <linux/mempool.h>
> +#include <linux/semaphore.h>
>  #include <trace/events/netfs.h>
>  #include <trace/events/fscache.h>
>
> @@ -46,6 +48,8 @@ extern spinlock_t netfs_proc_lock;
>  extern mempool_t netfs_request_pool;
>  extern mempool_t netfs_subrequest_pool;
>  extern mempool_t netfs_folioq_pool;
> +extern mempool_t netfs_bvecq_pool[4];
> +extern struct semaphore netfs_bvecq_pool_sem[4];
>
>  #ifdef CONFIG_PROC_FS
>  static inline void netfs_proc_add_rreq(struct netfs_io_request *rreq)
> @@ -205,6 +209,7 @@ extern atomic_t netfs_n_wh_retry_write_subreq;
>  extern atomic_t netfs_n_wb_lock_skip;
>  extern atomic_t netfs_n_wb_lock_wait;
>  extern atomic_t netfs_n_folioq;
> +extern atomic_t netfs_n_bvecq;
>
>  int netfs_stats_show(struct seq_file *m, void *v);
>
> diff --git a/fs/netfs/main.c b/fs/netfs/main.c
> index 609e22e8f76a..a185419a4039 100644
> --- a/fs/netfs/main.c
> +++ b/fs/netfs/main.c
> @@ -7,7 +7,6 @@
>
>  #include <linux/module.h>
>  #include <linux/export.h>
> -#include <linux/mempool.h>
>  #include <linux/proc_fs.h>
>  #include <linux/seq_file.h>
>  #include "internal.h"
> @@ -30,6 +29,9 @@ mempool_t netfs_request_pool;
>  mempool_t netfs_subrequest_pool;
>  mempool_t netfs_folioq_pool;
>
> +mempool_t netfs_bvecq_pool[4]; /* unused (NO_POOL), REQ_POOL, SUBREQ_POO=
L, unused */
> +struct semaphore netfs_bvecq_pool_sem[4];
> +
>  #ifdef CONFIG_PROC_FS
>  LIST_HEAD(netfs_io_requests);
>  DEFINE_SPINLOCK(netfs_proc_lock);
> @@ -111,6 +113,42 @@ static int __init netfs_init(void)
>         if (mempool_init_kmalloc_pool(&netfs_folioq_pool, 100, sizeof(str=
uct folio_queue)) < 0)
>                 goto error_folioq_pool;
>
> +       /* We set up multiple bvecq emergency pools: one for requests and=
 one
> +        * for subrequests, though there may also need to be one for
> +        * reconnection.  This is needed to avoid deadlock as a process w=
ill
> +        * allocate for request and then for subrequest whilst still hold=
ing
> +        * the first alloc (and may go through reconnection whilst settin=
g up a
> +        * subrequest).
> +        *
> +        * For the request pool, we allocate 100 bvecqs in the pool, but =
only
> +        * allow half that number of processes to access the pool at any =
one
> +        * time - which means at least one process will be able to access=
 two
> +        * bvecqs.  Combined with accelerated issuing of subreqs be a pro=
cess
> +        * using the pool, the pool should refill at a reasonable pace.
> +        *
> +        */
> +       int nr_per_proc =3D 2;
> +       int nr_procs =3D 50;
> +
> +       if (mempool_init_kmalloc_pool(&netfs_bvecq_pool[1], nr_per_proc *=
 nr_procs,
> +                                     BVECQ_POOL_SIZE) < 0)
> +               goto error_bvecq_pool_1;
> +       sema_init(&netfs_bvecq_pool_sem[1], nr_procs);
> +
> +       /* For the subrequest pool, the allocation is expected to be set =
up in
> +        * one go and torn down in one go (e.g. allocating a cifs encrypt=
ion
> +        * buffer) and an allocation may be quite large.  Support up to 1=
6MiB of
> +        * bufferage in a single chain, and allow two concurrent chain
> +        * allocations.
> +        */
> +       nr_per_proc =3D DIV_ROUND_UP((16 << 20) / PAGE_SIZE, BVECQ_POOL_S=
LOTS);
> +       nr_procs =3D 2;
> +
> +       if (mempool_init_kmalloc_pool(&netfs_bvecq_pool[2], nr_per_proc *=
 nr_procs,
> +                                     BVECQ_POOL_SIZE) < 0)
> +               goto error_bvecq_pool_2;
> +       sema_init(&netfs_bvecq_pool_sem[2], nr_procs);
> +
>         netfs_request_slab =3D kmem_cache_create("netfs_request",
>                                                sizeof(struct netfs_io_req=
uest), 0,
>                                                SLAB_HWCACHE_ALIGN | SLAB_=
ACCOUNT,
> @@ -163,6 +201,10 @@ static int __init netfs_init(void)
>  error_reqpool:
>         kmem_cache_destroy(netfs_request_slab);
>  error_req:
> +       mempool_exit(&netfs_bvecq_pool[2]);
> +error_bvecq_pool_2:
> +       mempool_exit(&netfs_bvecq_pool[1]);
> +error_bvecq_pool_1:
>         mempool_exit(&netfs_folioq_pool);
>  error_folioq_pool:
>         return ret;
> @@ -177,6 +219,8 @@ static void __exit netfs_exit(void)
>         kmem_cache_destroy(netfs_subrequest_slab);
>         mempool_exit(&netfs_request_pool);
>         kmem_cache_destroy(netfs_request_slab);
> +       mempool_exit(&netfs_bvecq_pool[2]);
> +       mempool_exit(&netfs_bvecq_pool[1]);
>         mempool_exit(&netfs_folioq_pool);
>  }
>  module_exit(netfs_exit);
> diff --git a/fs/netfs/objects.c b/fs/netfs/objects.c
> index 4b8d20559b0e..6d7839c0498d 100644
> --- a/fs/netfs/objects.c
> +++ b/fs/netfs/objects.c
> @@ -6,7 +6,6 @@
>   */
>
>  #include <linux/slab.h>
> -#include <linux/mempool.h>
>  #include "internal.h"
>
>  static void netfs_free_request(struct work_struct *work);
> diff --git a/fs/netfs/rolling_buffer.c b/fs/netfs/rolling_buffer.c
> index d30d5ef6d86e..4347c99452d8 100644
> --- a/fs/netfs/rolling_buffer.c
> +++ b/fs/netfs/rolling_buffer.c
> @@ -6,7 +6,6 @@
>   */
>
>  #include <linux/bitops.h>
> -#include <linux/mempool.h>
>  #include <linux/pagemap.h>
>  #include <linux/rolling_buffer.h>
>  #include <linux/slab.h>
> diff --git a/fs/netfs/stats.c b/fs/netfs/stats.c
> index 9a607c4e62dd..07c5f9165768 100644
> --- a/fs/netfs/stats.c
> +++ b/fs/netfs/stats.c
> @@ -47,6 +47,7 @@ atomic_t netfs_n_wh_retry_write_subreq;
>  atomic_t netfs_n_wb_lock_skip;
>  atomic_t netfs_n_wb_lock_wait;
>  atomic_t netfs_n_folioq;
> +atomic_t netfs_n_bvecq;
>
>  int netfs_stats_show(struct seq_file *m, void *v)
>  {
> @@ -88,10 +89,13 @@ int netfs_stats_show(struct seq_file *m, void *v)
>                    atomic_read(&netfs_n_rh_retry_read_subreq),
>                    atomic_read(&netfs_n_wh_retry_write_req),
>                    atomic_read(&netfs_n_wh_retry_write_subreq));
> -       seq_printf(m, "Objs   : rr=3D%u sr=3D%u foq=3D%u wsc=3D%u\n",
> +       seq_printf(m, "Objs   : rr=3D%u sr=3D%u bq=3D%u foq=3D%u bqs=3D%d=
,%d wsc=3D%u\n",
>                    atomic_read(&netfs_n_rh_rreq),
>                    atomic_read(&netfs_n_rh_sreq),
> +                  atomic_read(&netfs_n_bvecq),
>                    atomic_read(&netfs_n_folioq),
> +                  READ_ONCE(netfs_bvecq_pool_sem[1].count),
> +                  READ_ONCE(netfs_bvecq_pool_sem[2].count),
>                    atomic_read(&netfs_n_wh_wstream_conflict));
>         seq_printf(m, "WbLock : skip=3D%u wait=3D%u\n",
>                    atomic_read(&netfs_n_wb_lock_skip),
> diff --git a/include/linux/bvecq.h b/include/linux/bvecq.h
> index 77fd07852c33..676cccb6ce2c 100644
> --- a/include/linux/bvecq.h
> +++ b/include/linux/bvecq.h
> @@ -21,6 +21,20 @@ enum bvecq_mem {
>         BVECQ_MEM_ALLOCED,      /* Memory alloc'd by bvecq - can be freed=
/pooled */
>  } __mode(byte);
>
> +/*
> + * There are two emergency pools from which bvecqs can be allocated unde=
r OOM
> + * conditions.  These are intended for use in writeback where allocation=
 is not
> + * typically allowed to fail.  One pool is for request-level allocs and =
one is
> + * for subreq-level allocs - having two pools prevents the two levels fr=
om
> + * blocking each other; further, the two pools can have different ratios=
 and
> + * capacities.
> + */
> +enum bvecq_pool {
> +       BVECQ_USE_NO_POOL       =3D 0,    /* Don't use a pool */
> +       BVECQ_USE_REQ_POOL      =3D 1,    /* Use the request-level pool *=
/
> +       BVECQ_USE_SUBREQ_POOL   =3D 2,    /* Use the subrequest-level poo=
l */
> +};
> +
>  /*
>   * Segmented bio_vec queue.
>   *
> @@ -43,8 +57,139 @@ struct bvecq {
>         u16             max_slots;      /* Number of elements allocated i=
n bv[] */
>         enum bvecq_mem  mem_type:3;     /* What sort of memory and how to=
 free it */
>         bool            inline_bv:1;    /* T if __bv[] is being used */
> +       enum bvecq_pool from_pool;      /* Which pool the bvecq can be re=
turned to (if any) */
>         struct bio_vec  *bv;            /* Pointer to array of page fragm=
ents */
>         struct bio_vec  __bv[];         /* Default array (if ->inline_bv)=
 */
>  };
>
> +/* Number of slots in a 512-byte mempool-backed bvecq. */
> +#define BVECQ_POOL_SIZE 512
> +#define BVECQ_POOL_SLOTS ((BVECQ_POOL_SIZE - sizeof(struct bvecq)) / siz=
eof(struct bio_vec))
> +
> +/* Number of slots in a 4K bvecq. */
> +#define BVECQ_4KB_SLOTS  ((4096 - sizeof(struct bvecq)) / sizeof(struct =
bio_vec))
> +
> +/* Maximum number of slots in an inline allocation */
> +#define BVECQ_MAX_INLINE_SLOTS USHRT_MAX
> +
> +/* Allocation flags */
> +#define BVECQ__USE_POOL                0x03    /* As enum bvecq_pool */
> +#define BVECQ_SHORT_OKAY       0x04    /* A short alloc due to OOM is ok=
ay */
> +#define BVECQ_HIT_OOM          0x08    /* OOM was hit during allocation =
(set by alloc func) */
> +#define BVECQ_HOLD_POOL_SEM    0x10    /* The caller now holds a sem on =
the emergency pool */
> +
> +void bvecq_dump(const struct bvecq *bq);
> +struct bvecq *bvecq_alloc_one(size_t nr_slots, gfp_t gfp, unsigned int *=
flags);
> +struct bvecq *bvecq_alloc_chain(size_t nr_slots, gfp_t gfp, unsigned int=
 *flags);
> +struct bvecq *bvecq_alloc_buffer2(size_t size, unsigned int pre_slots, g=
fp_t gfp,
> +                                 unsigned int *flags);
> +void bvecq_put(struct bvecq *bq);
> +int bvecq_expand_buffer(struct bvecq **_buffer, size_t *_cur_size, size_=
t size, gfp_t gfp);
> +void bvecq_pool_unlock(unsigned int *flags);
> +
> +/**
> + * bvecq_alloc_buffer - Allocate a bvecq chain and populate with buffers
> + * @size: Target size of the buffer (can be 0 for an empty buffer)
> + * @gfp: The allocation constraints
> + * @flags: Pointer to the allocation flags
> + *
> + * Wrapper around ``bvecq_alloc_buffer2()``.
> + *
> + * Return: The first node pointer or NULL on allocation failure.
> + */
> +static inline struct bvecq *bvecq_alloc_buffer(size_t size, gfp_t gfp, u=
nsigned int *flags)
> +{
> +       return bvecq_alloc_buffer2(size, 0, gfp, flags);
> +}
> +
> +/**
> + * bvecq_get - Get a ref on a bvecq
> + * @bq: The bvecq to get a ref on
> + *
> + * Return: @bq.
> + */
> +static inline struct bvecq *bvecq_get(struct bvecq *bq)
> +{
> +       refcount_inc(&bq->ref);
> +       return bq;
> +}
> +
> +/**
> + * bvecq_is_full - Determine if a bvecq is full
> + * @bvecq: The object to query
> + *
> + * Return: true if full; false if not.
> + */
> +static inline bool bvecq_is_full(const struct bvecq *bvecq)
> +{
> +       return bvecq->nr_slots >=3D bvecq->max_slots;
> +}
> +
> +/**
> + * bvecq_filled_to - Release filled slots with release barrier
> + * @bvecq: The object modified
> + * @to: The latest slot filled + 1
> + */
> +static inline void bvecq_filled_to(struct bvecq *bvecq, unsigned int to)
> +{
> +       /* Set the slot counter after filling the slot */
> +       smp_store_release(&bvecq->nr_slots, to);
> +}
> +
> +/**
> + * bvecq_nr_slots_acquire - Get the number of filled slots with acquire =
barrier
> + * @bvecq: The object to query
> + *
> + * Return: The number of filled slots
> + */
> +static inline unsigned int bvecq_nr_slots_acquire(const struct bvecq *bv=
ecq)
> +{
> +       /* Read the slot counter before looking at the slot */
> +       return smp_load_acquire(&bvecq->nr_slots);
> +}
> +
> +/**
> + * bvecq_acquire_slot - Determine if a slot is valid with acquire barrie=
r
> + * @bvecq: The object to query
> + * @slot: The next slot
> + *
> + * Return: true if valid; false if might not be valid
> + */
> +static inline bool bvecq_acquire_slot(const struct bvecq *bvecq, unsigne=
d int slot)
> +{
> +       /* Read the slot counter before looking at the slot */
> +       return slot < bvecq_nr_slots_acquire(bvecq);
> +}
> +
> +/**
> + * bvecq_append - Get the next bvecq with appropriate barrier
> + * @to: The bvecq to append to
> + * @add: The bvecq to append
> + *
> + * Attach a new bvecq to a chain using an appropriate barrier to protect=
 the
> + * write.
> + *
> + * [!] Note that this function transfers the caller's ref to the chain.
> + */
> +static inline void bvecq_append(struct bvecq *to, struct bvecq *add)
> +{
> +       add->prev =3D to;
> +
> +       /* Make sure the initialisation is stored before the next pointer=
. */
> +       smp_store_release(&to->next, add);
> +}
> +
> +/**
> + * bvecq_next - Get the next bvecq with appropriate barrier
> + * @bq: The bvecq to start from
> + *
> + * Return: The next bvecq in a chain, using an appropriate barrier to pr=
otect
> + * the access.
> + */
> +static inline struct bvecq *bvecq_next(const struct bvecq *bq)
> +{
> +       /* Read the contents of the next node after the pointer to it. */
> +       return smp_load_acquire(&bq->next);
> +}
> +
>  #endif /* _LINUX_BVECQ_H */
> diff --git a/include/linux/netfs.h b/include/linux/netfs.h
> index e5961450f3f1..2cf1163aafa6 100644
> --- a/include/linux/netfs.h
> +++ b/include/linux/netfs.h
> @@ -17,6 +17,7 @@
>  #include <linux/workqueue.h>
>  #include <linux/fs.h>
>  #include <linux/pagemap.h>
> +#include <linux/bvecq.h>
>  #include <linux/uio.h>
>  #include <linux/rolling_buffer.h>
>
>
>
