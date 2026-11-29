Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990112;
	b=xb5EN20IbnvFN6Ws1kYQUmTtNy2FP84Efw/FmUlxfesXdoBoCWa6OFz2xcH5vsNEoEhe
	 Z+QvVx0qpAXc/jNnGNOnDJzFPlvBUxYccAhD0O823me6lL+Lk3w+mRfNx7ftTGXzJUJY0
	 BPJwZ1wWquBZAFk1Nc6ZitcGIm963fb4YoSB4uwDFMQy8OWbWfXxv7b3B8inb0eC8LOfs
	 yE5gzYzSTa06zSnmlOpJa0/3/07NY0y+uX2FAv46Re6K6Vc1n87Yw0Jv8Hs4fQJjJ5qdo
	 4VUrsggTsGa2NbxjmYpXk+wr9Q0TG7AGIathYkm/wPjn0qk+Qd0jN9jyxfKiqlITqmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=0+mxaLzWy2w118jry1ItWyINEjBxhef/SAww8KP41hM=;
	b=Ru4QtsMjp523YJZ89yAzcdiAHKbYJX2s1QDvhSbtvIwRJatyJ70/jcacfOUhlFOYtJvs
	 9WZtXzfuBsXgzsjOGDnMFzWq7Z6J26YkABu/n0r6Lc/ZM6KYIpkB5fRyEjxQHu2X9+/nd
	 mJaHd4BTACDEhL/unCjoijPy8ncr+qIk2qo0zs5Ywb65ym9hDgDUYSov6K2L5yy9Tdefv
	 Gxq40PEXrOjo2qsZrm1bHlz6ZuBxNmR4yLPNIcPMOg7UX8tBoC8o7JDQEExt03JmrzPf8
	 8SGtPadziBogUdKVlGw3Cf2klsD4tYaWfp7QuCLNP3i7Rx/eistyghFECPDu/2no00Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjF6lHlJ;
	arc=none smtp.remote-ip=209.85.167.182
Received: from mail-oi1-f182.google.com (mail-oi1-f182.google.com [209.85.167.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46F76606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 22:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46F76606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JjF6lHlJ
Received: by mail-oi1-f182.google.com with SMTP id 5614622812f47-53ec92375d2so6051108b6e.1
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 14:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990111; x=1796594911; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=0+mxaLzWy2w118jry1ItWyINEjBxhef/SAww8KP41hM=;
        b=JjF6lHlJu+oemk4yBD8XuzccK0LWcBB9KfeYZk4gXuD1RtftlEfVRrB6VDe2ysPJq7
         z7b/b8WhYUNtLMoHUe2MY1Bjim8UrQeadYrU5LXvaPd8vqAstGzSFJD0NFT+XwUDOjk1
         6Q6d05fSLbTQqMpyA8i/L8oOND1lC+x4T+wWmPxIaTQNaR8J5pz5Vlax90BzZevqLVnR
         R0Y1Z1W/5p8Vm3ylJoUfMCbfDtQa1YuR/zOSOMtx+SQ9nn0DmL1l+Gh4/zz8irAoJMjB
         +2O/ladgm/TGEfmrGd6BsXj66xI6yycVQBN7+KYYjSjNMsbEY3MuogWtTocn/6A1742g
         ky8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990111; x=1796594911;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0+mxaLzWy2w118jry1ItWyINEjBxhef/SAww8KP41hM=;
        b=KQ8eQPgvpDJ3tdgNSnEqvLL1sGIYIoZVm7bR5dm9uK8r+2nnaT0v8YeybOd9cTFKva
         3XEkMXqGqqp5jmV3Mq9HWffl2LVCN+XWD8ZjV2ecbPKEAg66uMDJXnVLcIzViXJaPe85
         rGrEuulXzpWlwUYmz+fikXYH74FqPpP7t5Xr/LpNj8rw143V1aSf1RRiPzPZusY/TsoN
         7pd7VeLC13GQC07YsRjY5EKOtwlabldHu8frlLV/N3DZAjjBdHlqPheO6vxFSNPGlvwH
         3/l7bTSIZsFnN3e4Xd8rCEbC9MiJPBDPLLjdonqjBlu3F+l8+Qyq/79BhMKcaS+j+0fa
         PJEQ==
X-Forwarded-Encrypted: i=1; AL+hErF5fUHa8Im1x3PPnYoiqomQVPDAXW41J0rfxCkCwiIMVJQeVC1d677md2o+qKydOL40DDvqXkOvFUU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9mjNQi7BqXI1gZd9W0IfJ1DRa4gQ+yW1AvPwgyPVEEJ1GphY6I
	hq8wAUQtMIRxadYTGLFlq3pocXs1hjQHx5kfsolwDADbhTSrrFIlbNQFlAZGAdo=
X-Gm-Gg: AZFdTZdUIchTkxRS+6qA4YCDz5nJdp1gv1HcsxKJC4CudEHLtLHxSgw/GV/ycSF5qUs
	Z+Npar3oW9vaw3XmCNmgPa/mC2ijSsikdE1oqB/ZFzWrIsn2nvU7PV5gMQTkHoA+y0O4eHh1+8L
	UixQ86cCgJtVnjYnUlKyzadCGk4dc8/qMs0YBhYqN5GC8QACfBOrwKea6rgC7aBDByauM6oB2tQ
	afd+6Fo51CBe2WgnsOutAmtK2RZ2ZVqlH4tHXGkEtkm7S4dV8RQbKzI/48pHMQ4OYiMfv3UmE4A
	D9yybII+P9YdwNn6oY7JmZxOVYi13PgWQyFYtGy0iaq6kxZpJONShHTrtHqZyqvMtkAdwLnC85H
	/anUaAVdYmEZPod+rEiawAkeMChZiBxjHIt+y4kPMgF7dGaxRqLVng9N1HkCyPARdHveHl+U8/f
	FV8vG0bj6CPhDbS9L+14XTPuU/7IkrYlwQR47Dz5wOYyZVmQmCzBlc/i/mVS2V1zljws8UWZwO2
	KKNpouFbzJROE+Xp1YfJawv7djcyKdHLZpR4K/ar9/QuLFzeiVle6CG8USC9sWsRrqBn1N6Lrsp
	UXPBwTwC1ABugd4KCUhI5Cd2gl7Sec4mgM3cNzgtCWj3lUy8ehX9rS8XT8Wmr1RPmUJ2xaDn5lh
	k0oPxf/TFLAksp5B0iTSa6Ns2buOglKxTLFqgMfBfwQiJTdODJwkS4qVPVW6qjElQ95yptCgY51
	KyKnwKNAaGmfF2
X-Received: by 2002:a05:6808:16a4:b0:571:dd6a:378f with SMTP id 5614622812f47-57a0d705448mr27681472b6e.62.1795990111165;
        Sun, 29 Nov 2026 14:08:31 -0800 (PST)
Received: from [192.168.75.157] (162-232-235-235.lightspeed.livnmi.sbcglobal.net. [162.232.235.235])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57a34252251sm24402789b6e.6.2026.11.29.14.08.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:08:30 -0800 (PST)
Message-ID: <e25aec7d635a3e9f3a59ca0d97ba9aff6ee5cacc.camel@gmail.com>
Subject: Re: [PATCH v3 5/6] pNFS: answer a file recall with NFS4ERR_DELAY
 while I/O drains
From: Trond Myklebust <trondmy@gmail.com>
To: ben.coddington@hammerspace.com
Cc: anna@kernel.org, snitzer@kernel.org, linux-nfs@vger.kernel.org
Date: Sun, 29 Nov 2026 17:08:28 -0500
In-Reply-To: <9a4784a439d540b7ffdba1c201fce5f87e351b1e.1793627813.git.bcodding@hammerspace.com>
References:
	 <9a4784a439d540b7ffdba1c201fce5f87e351b1e.1793627813.git.bcodding@hammerspace.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: linux-nfs@vger.kernel.org
List-Id: <linux-nfs.vger.kernel.org>
List-Post: <mailto:linux-nfs@vger.kernel.org>
List-Help: <mailto:linux-nfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-nfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-nfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-nfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, 02 Nov 2026 08:56:52 -0500, Benjamin Coddington
<ben.coddington@hammerspace.com> wrote:
> recalled range is still in use, answer NFS4ERR_DELAY.  As for a valid
> layout, cancel the I/O on those segments if clora_changed is set, but
only
> for the first such recall.  Set NFS_LAYOUT_BULK_RECALL so that I/O
needing

The cancellation is skipped whenever NFS_LAYOUT_BULK_RECALL is already
set.
That includes a flag left by an earlier bulk recall or CB_RECALL_ANY on
the same invalid layout, not only by an earlier file recall.

[ ... ]

> won't grant while the recall is outstanding.  The flag is cleared
when the
> last segment is freed, and the resent recall is answered
> NFS4ERR_NOMATCHING_LAYOUT.  This relies on "pNFS: clear

For a recall that covers only part of the file, or only one iomode, the
resend is answered NFS4ERR_NOMATCHING_LAYOUT once the matching segments
are freed. The flag stays set until the other segments are freed as
well, and LAYOUTGET for the whole file is blocked until then. This is
after the server has seen the recall complete, so "a LAYOUTGET the
server won't grant while the recall is outstanding" no longer applies
during that time.

[ ... ]

> diff --git a/fs/nfs/callback_proc.c b/fs/nfs/callback_proc.c
> index 722bb5475a48..a132990194cb 100644
> --- a/fs/nfs/callback_proc.c
> +++ b/fs/nfs/callback_proc.c
> @@ -276,6 +276,18 @@ static u32 initiate_file_draining(struct
nfs_client *clp,
> goto out;
> }
> pnfs_get_layout_hdr(lo);
> + if (!pnfs_layout_is_valid(lo) &&
> + nfs4_stateid_match_other(&lo->plh_stateid, &args->cbl_stateid) &&
> + pnfs_invalid_layout_busy(lo, &args->cbl_range,
> + be32_to_cpu(args->cbl_stateid.seqid),
> + args->cbl_layoutchanged &&
> + !test_bit(NFS_LAYOUT_BULK_RECALL,
> + &lo->plh_flags))) {
> + /* Block LAYOUTGET until I/O on the invalidated layout drains */
> + set_bit(NFS_LAYOUT_BULK_RECALL, &lo->plh_flags);

Can this flag stay set for good on a file whose layouts carry
FF_FLAGS_NO_IO_THRU_MDS?

It is only cleared in pnfs_layout_remove_lseg(), once plh_segs is
empty, so every lseg reference has to be put first. One of those
references can be the pg_lseg of an nfs_writepages() descriptor. That
descriptor keeps pg_lseg across folios while writeback_iter() sleeps in
folio_lock().

A reader that holds a folio lock waits for this flag to clear. On a
hard mount, or a soft mount with io_maxretrans left at 0, nothing
limits the wait:

nfs_read_folio()                      /* folio locked */
  nfs_do_read_folio()
    ff_layout_pg_init_read()
      ff_layout_pg_get_read()
        pnfs_update_layout()          /* NULL, NFS_LAYOUT_BULK_RECALL
*/
      out_nolseg:
        if (!nfs_no_io_thru_mds(pgio->pg_inode))
                goto out_mds;
      retry_nolseg:
        ff_layout_pg_retry_wait()     /* ssleep(1), goto retry */

If that folio is in the batch nfs_writepages() is walking, writeback
blocks in writeback_get_folio()->folio_lock() while it still holds the
invalidated lseg. The reader is then waiting for that lseg to be freed.

Every resend of the recall is answered NFS4ERR_DELAY. Fencing on the
server does not clear a client-side flag, so the cycle only ends if the
reader gets a fatal signal, or reaches a non-zero io_maxretrans on a
soft mount.

pnfs_update_layout() returns NULL without sending a LAYOUTGET, so no
reply from the server can end the reader's wait either:

 if (test_bit(NFS_LAYOUT_BULK_RECALL, &lo->plh_flags)) {
 ...
 goto out_unlock;
 }

An O_DIRECT write whose buffer is an mmap of the same file looks like
it can do this on its own. nfs_direct_write_schedule_iovec() keeps
desc.pg_lseg while nfs_direct_extract_pages() faults the buffer in.

The same cycle already exists after a bulk recall of a valid layout,
because pnfs_layout_free_bulk_destroy_list() sets the flag. Before this
patch, though, a file recall on an invalid layout got
NFS4ERR_NOMATCHING_LAYOUT and the reader got a new layout. "pNFS: don't
send _NOMATCHING_LAYOUT if still doing IO on a layout" lets bulk
recalls and CB_RECALL_ANY set the flag on invalid layouts as well.

Does the read-side wait, or a writeback descriptor holding pg_lseg
across folio_lock(), need to be dealt with before file recalls start
setting this flag?

> + rv =3D NFS4ERR_DELAY;
> + goto unlock;
> + }

[ ... ]

I've kept 1/6 through 4/6 in my testing branch, but dropped this one
for now.

On Mon, Nov 02, 2026 08:57 AM, Benjamin Coddington
<ben.coddington@hammerspace.com> wrote:
> From: Benjamin Coddington <bcodding@hammerspace.com>
>=20
> A layout stateid can be invalidated without a LAYOUTRETURN, for
> example by
> pnfs_destroy_layout() after an NFS4ERR_BADHANDLE, while I/O still
> holds
> its layout segments.=C2=A0 pnfs_check_callback_stateid() then answers a
> CB_LAYOUTRECALL for the file with NFS4ERR_NOMATCHING_LAYOUT, so the
> server
> treats the layout as returned while that I/O can still reach the
> storage
> device.
>=20
> If the recall matches the invalid layout stateid and a segment within
> the
> recalled range is still in use, answer NFS4ERR_DELAY.=C2=A0 As for a vali=
d
> layout, cancel the I/O on those segments if clora_changed is set, but
> only
> for the first such recall.=C2=A0 Set NFS_LAYOUT_BULK_RECALL so that I/O
> needing
> a new layout goes through the MDS, or is retried if the layout
> doesn't
> allow I/O through the MDS, rather than waiting on a LAYOUTGET the
> server
> won't grant while the recall is outstanding.=C2=A0 The flag is cleared
> when the
> last segment is freed, and the resent recall is answered
> NFS4ERR_NOMATCHING_LAYOUT.=C2=A0 This relies on "pNFS: clear
> NFS_LAYOUT_BULK_RECALL when an invalid layout's last segment is
> freed" to
> clear the flag.
>=20
> Fixes: bd3d16a887b0 ("NFSv4.1: Fix a potential layoutget/layoutrecall
> deadlock")
> Signed-off-by: Benjamin Coddington <bcodding@hammerspace.com>
> ---
> =C2=A0fs/nfs/callback_proc.c | 12 ++++++++++++
> =C2=A0fs/nfs/pnfs.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 | 30 ++++++++++++++=
++++++++++++++++
> =C2=A0fs/nfs/pnfs.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 |=C2=A0 3 +++
> =C2=A03 files changed, 45 insertions(+)
>=20
> diff --git a/fs/nfs/callback_proc.c b/fs/nfs/callback_proc.c
> index 722bb5475a48..a132990194cb 100644
> --- a/fs/nfs/callback_proc.c
> +++ b/fs/nfs/callback_proc.c
> @@ -276,6 +276,18 @@ static u32 initiate_file_draining(struct
> nfs_client *clp,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto out;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 }
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 pnfs_get_layout_hdr(lo);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0if (!pnfs_layout_is_valid(lo) &&
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0nfs4_stateid_match_other(&lo->p=
lh_stateid, &args-
> >cbl_stateid) &&
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pnfs_invalid_layout_busy(lo, &a=
rgs->cbl_range,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 be32_to_cpu(args-
> >cbl_stateid.seqid),
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 args->cbl_layoutcha=
nged &&
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0
> !test_bit(NFS_LAYOUT_BULK_RECALL,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 &lo->plh_flags))) {
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0/* Block LAYOUTGE=
T until I/O on the invalidated
> layout drains */
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0set_bit(NFS_LAYOU=
T_BULK_RECALL, &lo->plh_flags);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0rv =3D NFS4ERR_DE=
LAY;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0goto unlock;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0}
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 rv =3D pnfs_check_callback_stateid(lo, &args-=
>cbl_stateid,
> cps);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (rv !=3D NFS_OK)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 goto unlock;
> diff --git a/fs/nfs/pnfs.c b/fs/nfs/pnfs.c
> index 2d2904eb7d34..5429ab72c4ba 100644
> --- a/fs/nfs/pnfs.c
> +++ b/fs/nfs/pnfs.c
> @@ -2766,6 +2766,36 @@ pnfs_mark_matching_lsegs_return(struct
> pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 return -ENOENT;
> =C2=A0}
>=20
> +/**
> + * pnfs_invalid_layout_busy - check for I/O on segments of an
> invalid layout
> + * @lo: pointer to the invalid layout header
> + * @recall_range: range being recalled
> + * @seq: seqid of the recall
> + * @cancel_io: cancel I/O on the matching segments
> + *
> + * Returns true if any segment matching the recall is still in use.
> + */
> +bool pnfs_invalid_layout_busy(struct pnfs_layout_hdr *lo,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct pnfs_layout_range
> *recall_range,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0u32 seq, bool cancel_io)
> +{
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0struct nfs_server *server =3D NFS_SERVER(lo->=
plh_inode);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0struct pnfs_layout_segment *lseg;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0bool busy =3D false;
> +
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0assert_spin_locked(&lo->plh_inode->i_lock);
> +
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0list_for_each_entry(lseg, &lo->plh_segs, pls_=
list) {
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!pnfs_match_l=
seg_recall(lseg, recall_range, seq))
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0continue;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0busy =3D true;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0if (!cancel_io)
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0break;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0pnfs_lseg_cancel_=
io(server, lseg, NULL);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0}
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0return busy;
> +}
> +
> =C2=A0static void
> =C2=A0pnfs_mark_layout_for_return(struct inode *inode,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 const struct pnfs_layout_range *range,
> diff --git a/fs/nfs/pnfs.h b/fs/nfs/pnfs.h
> index 2774d4adf4c3..0fb3c7fd8a27 100644
> --- a/fs/nfs/pnfs.h
> +++ b/fs/nfs/pnfs.h
> @@ -323,6 +323,9 @@ int pnfs_mark_matching_lsegs_return(struct
> pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const struct pnfs_layout_range
> *recall_range,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 u32 seq, bool cancel_io,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 const struct nfs4_deviceid *devid);
> +bool pnfs_invalid_layout_busy(struct pnfs_layout_hdr *lo,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0const struct pnfs_layout_range
> *recall_range,
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0u32 seq, bool cancel_io);
> =C2=A0int pnfs_mark_layout_stateid_invalid(struct pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct list_head =
*lseg_list);
> =C2=A0bool pnfs_roc(struct inode *ino, struct nfs4_layoutreturn_args
> *args,
> --=20
> 2.53.0
>=20

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
