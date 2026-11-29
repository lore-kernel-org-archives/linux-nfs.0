Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795990205;
	b=cXAho2r15QLXwBuxJs9vP3i1ApwTR9gGGoiYi7U2/SkTSe1Q0xMHJu1eNGInyajUKQaY
	 9ltvx8Inhs2sxNdumADSbIZ752WkWG0dIRixRLmqYm4OVTr4bedXRwyZLSPDPuvzIzStm
	 bUFP0gi3+bAZmctP8VilwTS8Bdewo5vQZVhYQXP/MV14jXPex5VD2E7MUnJ/Ik9UKXg7K
	 E4C2ugG8TssGjAOzuKvN6zi5d2dwGBdTCAemfDER2hn7N7M5A+/zYVGmxM8e/C9YWPzfG
	 Qz9rXAZicEfiPXy3ItINIuAaIjGLvEmbG9pOypf8qH/nmyp7BVkZD5IjX71HTyFKpRg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795990205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Subject:From:To:Cc:Date:In-Reply-To:References:
	 Content-Type:Content-Transfer-Encoding:User-Agent:MIME-Version;
	bh=44fu1taQo66BIfAKXUvuNIgiUAcQhkoNhzS38WjUHs8=;
	b=vEdn1tslq/WjzFSZ/PN3jE7qaX9BPPOd1S51PiTzmV5/LH9wj2fCNJG/vj3a4qs0g5P7
	 U9tdouWLbRaSnFokGC3tZ8WazPoTN/Iwof+iLqFRpFbvBJbBefGXq1G/4JoeRqKHa0sL7
	 GjOug4aSmZ1Du650Ug04PjSqMcvEPuYNsDGrCUP1GG+fr5vq16LFOyFoAD5PPKyT420fN
	 g+7WLJYgm9Amo6V2Zq+dQIq5ACysHxcBBrbYNr9o21ojA9et8/Ehlk4SEXAy5Ev/8dmQr
	 LrjhWYieJ80ReIKhddrpXAGcnVjytoE1cReVOEbVCDj6hSdGFNRTJWEx1xYNWPNuPVQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmremste;
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0EE606A31C
	for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 22:10:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0EE606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmremste
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-702fd86d674so6354128eaf.2
        for <linux-nfs@vger.kernel.org>; Sun, 29 Nov 2026 14:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795990204; x=1796595004; darn=vger.kernel.org;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=44fu1taQo66BIfAKXUvuNIgiUAcQhkoNhzS38WjUHs8=;
        b=rmremste4qqYP8fpofZ3CyOFAw3sAGCAV+fzgaa7aN763NTp8DoxfNVOFFjOjC0ZPH
         W3wz9TGWMhGqNJHekcm+RpFGFBBlANXmSHpWxOCn1CZFfmQzkXVvDcS8ZTe1Tpv4gzP+
         zevjqRJgEosgk9t++aZw4z6Iv33a3SW9Mv3qIKstRG4jaWDk/2W5Nw5c38kubGuW4NMp
         61ebX2rvXfZESITr//EJw5pWBbR4r3uZE6vJ4BY7MwyLngcJyrAh6h1sDYBGa+GUJiDd
         543Yiv+XoKg5LKXOmOvPc2jvHj2Sd3S4bqpqIoFwiWIt77voY7hF/tKJsELU7EhqMGwP
         myaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795990204; x=1796595004;
        h=mime-version:user-agent:content-transfer-encoding:content-type
         :references:in-reply-to:date:cc:to:from:subject:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=44fu1taQo66BIfAKXUvuNIgiUAcQhkoNhzS38WjUHs8=;
        b=SRw3p0op6gpNs6eSB35CA9k0QsA9IIkpD0mb4RpVLPbkt+l2TgieEVIgWYCz7ZOtUY
         DWXJ5uqrEQdEFpEdRXbKoHDDV1KXFOf6gC0y8ZbEDPjJz1PGn3pJmwN59WoPnvCdfgZC
         Pml3/iEyC8GiY6vunmRW83vXJLavwLECpWyy8HL8AJSA+fSA2A0W6Cm5+onKNUZXXuZz
         Z+CiHiPy+wO6MYGhwIhN1V2X+G4ZvgQ5IgCFqeA9zsyxgtC3xLioLrYwWBN59GdoZi3C
         4AJYL+jwv/kus8+F8WE9wD7DV2SxdVmxW1xHo7m12URy66TUUBfMMVpmVrioLNRnlJA/
         hJLw==
X-Forwarded-Encrypted: i=1; AL+hErGNmQNFT0TFC4hWdX07q+JfqTGCiCI4OoAEYdGO6G3hNPQnfnulK2GdmKdjOU+2lzVYImyavkz0tmc=@vger.kernel.org
X-Gm-Message-State: APuU4Z/cejvdVtr+icQyolFRJhmcYYv0we4+r6HcGS7tVOuqiHMEvSvL
	Amz8nleKonOqI0DdpfggfmpVMWjoTMYZ8LMDNJQlGoGXjBby10xbcvM=
X-Gm-Gg: AZFdTZfaoAQSwElwM7RzTbe0xH1Z5fMlF/mPLr5uqc4Sp6y/J/bJ22OO0AeYuSCJvGA
	zL5tpHXa70LN5hmy4FvqL+7ruCRF7NnZp+JkErKymmrm6OK0e5G/kOBMfT2uWmtukMexp4SqsY4
	wSU+n883dVBTQBuBlScvi08OT3F0sW41B1yJ1OHFQhM/EVQf/0PJH8su65Jdl9cCZ8qDM9xWpvq
	ePmckARNS9uyTvLpVv4dgMQT+ZTpzlYm2wKKrPIdkP61VRbDX50YUNX3jamfgq7V9mIlOmaJgmn
	Awz0IYigSsIEYV8PkPPog5/dFm2M0BcF630AfQvD1tHISd/ney4xNw9Ufktz/OZwu2gGPgZaN7b
	N/Gb84CQ+zZWihLvSxCxuW6gSgaK71IyudVzno08Ew3c7T3mDVejgi9YfwXUqeGGIkW1Vd31T6S
	Px6qS4UvwTxDz7t/Hkv8cNa1/VQ9WucyK/0KYxnHa83HKH3MUabLe+Mnpg//KWPJUAVKc54WVdV
	2oNbXbS8+6rAxfJ+ysNbH4uWn5ReUWJtK1DYXJq1e10wLzTT+PLxnmRWG500f5enbhnvEkVkuDV
	oDQTr4ZyClqEr06E2Yw/QOEhm86MOUW9FVQJIm9L6qH4UWUs+px4Tx101iIBjxELi1lzbLsx7iv
	yWGTipMiAKyP5oIMbPMXplsz+pLmicl/7055y7QbfgOoTtmw6WGx7ZF4tKGuCBKa5DTQupdfVrd
	5pD4U/0lEg3bIhAjEtg2CFKyN70yQUHBxLfQ==
X-Received: by 2002:a05:6820:1518:b0:71b:7b42:845d with SMTP id 006d021491bc7-71b7b428bfbmr12006365eaf.28.1795990204129;
        Sun, 29 Nov 2026 14:10:04 -0800 (PST)
Received: from [192.168.75.157] (162-232-235-235.lightspeed.livnmi.sbcglobal.net. [162.232.235.235])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bcf0794755sm26525180fac.10.2026.11.29.14.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 14:10:02 -0800 (PST)
Message-ID: <6573eab6a79414256d6c8227d57b744d1b1a03c5.camel@gmail.com>
Subject: Re: [PATCH v3 09/12] NFSv4/flexfiles: drop NFS4_FF_MIRROR_STAT_AVAIL
From: Trond Myklebust <trondmy@gmail.com>
To: snitzer@kernel.org
Cc: anna@kernel.org, snitzer@hammerspace.com, linux-nfs@vger.kernel.org, 
	jonathan.flynn@hammerspace.com
Date: Sun, 29 Nov 2026 17:10:00 -0500
In-Reply-To: <20261106182105.78611-10-snitzer@kernel.org>
References: <20261106182105.78611-10-snitzer@kernel.org>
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

On Fri, 06 Nov 2026 13:20:57 -0500, Mike Snitzer <snitzer@kernel.org>
wrote:
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c
b/fs/nfs/flexfilelayout/flexfilelayout.c
> index 45bb2b15b728b..4f27b1ea8b621 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.c
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.c
> @@ -812,7 +812,6 @@ nfs4_ff_layout_stat_io_start_read(struct inode
*inode,
> report =3D nfs4_ff_layoutstat_start_io(dss_info, &dss_info->read_stat,
> requested, now);
> spin_unlock(&dss_info->read_stat.lock);
> - set_bit(NFS4_FF_MIRROR_STAT_AVAIL, &mirror->flags);
> =20
> if (report)
> pnfs_report_layoutstat(inode, nfs_io_gfp_mask());

[ ... ]

> @@ -3150,13 +3147,26 @@ ff_layout_mirror_prepare_stats(struct
pnfs_layout_hdr *lo,
> mirror_ds =3D rcu_dereference(dss_info->mirror_ds);
> if (IS_ERR_OR_NULL(mirror_ds))
> continue;
> - if (!test_and_clear_bit(NFS4_FF_MIRROR_STAT_AVAIL,
> - &mirror->flags) &&
> +
> + spin_lock(&dss_info->read_stat.lock);
> + read_count =3D dss_info->read_stat.io_stat.ops_completed;
> + read_bytes =3D dss_info->read_stat.io_stat.bytes_completed;
> + spin_unlock(&dss_info->read_stat.lock);
> + spin_lock(&dss_info->write_stat.lock);
> + write_count =3D dss_info->write_stat.io_stat.ops_completed;
> + write_bytes =3D dss_info->write_stat.io_stat.bytes_completed;
> + spin_unlock(&dss_info->write_stat.lock);
> +
> + /* Skip a stripe with no completions since its last report */
> + ops =3D read_count + write_count;
> + if (ops =3D=3D dss_info->last_reported_ops &&
> type !=3D NFS4_FF_OP_LAYOUTRETURN)
> continue;

Can one mirror now take every slot in a LAYOUTSTATS report, so that the
other mirrors of the layout are never reported?

The walk still starts at the head of ff_layout->mirrors on every call:

    list_for_each_entry(mirror, &ff_layout->mirrors, mirrors) {
        for (dss_id =3D 0; dss_id < mirror->dss_count; ++dss_id) {
            dss_info =3D &mirror->dss[dss_id];
            if (i >=3D dev_limit)
                break;

dev_limit is PNFS_LAYOUTSTATS_MAXDEV (4) for LAYOUTSTATS.

ff_layout_alloc_lseg() calls ff_layout_add_mirror() for
mirror_array[0..n-1] in order, and ff_layout_add_mirror() uses
list_add().  So the head of the list is the last mirror of the layout.

Mirrored writes go to every mirror
(ff_layout_pg_get_mirror_count_write()).
Take a 2-mirror layout with 4 or more stripes under sustained writes.=20
The head mirror then has at least 4 stripes with new completions in
every interval.  It fills all 4 entries, and mirror_array[0] is never
reported in LAYOUTSTATS.

Before this patch, the per-mirror bit was cleared by the first usable
stripe of each mirror.  Each mirror (up to 4) therefore got one entry
per report.

LAYOUTRETURN is unchanged here.  NFS4_FF_OP_LAYOUTRETURN already
bypassed the bit, so it reported only the first 4 usable stripes from
the head.

Also, should a stripe that has only newly started I/O since its last
report still be reported?

Before this patch, the start paths set NFS4_FF_MIRROR_STAT_AVAIL, so a
mirror with no completions in the interval was still reported.  That
covers a stalled data server, whose reported ffil_ops_requested keeps
growing while ffil_ops_completed stays flat.  Now only ops_completed is
compared, so that mirror is skipped until something completes.

The I/O that triggers a report also calls pnfs_report_layoutstat()
before the RPC is sent.  If nothing has completed since the previous
snapshot, ff_layout_prepare_layoutstats() returns -ENOENT and no report
goes out.
last_report_time has already moved forward, so the next attempt waits
another full interval.  This can happen on a layout that has been idle
for longer than the interval before its first I/O.

RFC 8435 section 9.2.1 keeps the requested and completed counters
separate:
"There is no requirement that the client only report completed results
that have matching requested results from the reported period."  Would
it be better to compare the requested side too, for example
ops_completed plus ops_in_flight?

[ ... ]

I've dropped 09/12 and 10/12 from my testing branch for now. 11/12
still applies without them, but 12/12 does not, so I've held that one
back too.

On Fri, Nov 06, 2026 01:21 PM, Mike Snitzer <snitzer@kernel.org> wrote:
> From: Mike Snitzer <snitzer@hammerspace.com>
>=20
> Each DS RPC sets NFS4_FF_MIRROR_STAT_AVAIL twice, at start and at
> completion.=C2=A0 These are two atomic operations per RPC on a cacheline
> that
> all stripes of the mirror share.=C2=A0 The flag is read once per report
> interval.
>=20
> The flag also hides most stripes.=C2=A0 It is per mirror, but
> ff_layout_mirror_prepare_stats() tests and clears it in the per-
> stripe
> loop.=C2=A0 The first stripe clears it, so a LAYOUTSTATS report contains
> only
> the lowest usable stripe of each mirror.
>=20
> Remove the flag.=C2=A0 Record each stripe's completed ops when it is
> reported, and skip a stripe whose count did not change.=C2=A0 A report
> then
> contains each stripe that completed I/O since its last report, up to
> the
> dev_limit of the caller.=C2=A0 The reported values do not change.
> LAYOUTRETURN still reports every stripe that fits.
>=20
> The new last_reported_ops is in an existing hole in the read-mostly
> part
> of the stripe.=C2=A0 The I/O paths do not touch it, and the stripe stays
> 320
> bytes.=C2=A0 Both callers of ff_layout_mirror_prepare_stats() hold the
> inode's i_lock, which serializes it.
>=20
> NFS4_FF_MIRROR_STAT_AVAIL was the only flag in
> nfs4_ff_layout_mirror::flags, so remove that field too.
>=20
> Signed-off-by: Mike Snitzer <snitzer@hammerspace.com>
> ---
> =C2=A0fs/nfs/flexfilelayout/flexfilelayout.c | 38 ++++++++++++++---------=
-
> --
> =C2=A0fs/nfs/flexfilelayout/flexfilelayout.h |=C2=A0 5 ++--
> =C2=A02 files changed, 22 insertions(+), 21 deletions(-)
>=20
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.c
> b/fs/nfs/flexfilelayout/flexfilelayout.c
> index 45bb2b15b728b..4f27b1ea8b621 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.c
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.c
> @@ -812,7 +812,6 @@ nfs4_ff_layout_stat_io_start_read(struct inode
> *inode,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 report =3D nfs4_ff_layoutstat_start_io(dss_in=
fo, &dss_info-
> >read_stat,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0requested, now);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_unlock(&dss_info->read_stat.lock);
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0set_bit(NFS4_FF_MIRROR_STAT_AVAIL, &mirror->f=
lags);
>=20
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (report)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pnfs_report_layou=
tstat(inode, nfs_io_gfp_mask());
> @@ -832,7 +831,6 @@ nfs4_ff_layout_stat_io_end_read(struct rpc_task
> *task,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 requested, completed,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ktime_get(), task->tk_start);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_unlock(&dss_info->read_stat.lock);
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0set_bit(NFS4_FF_MIRROR_STAT_AVAIL, &mirror->f=
lags);
> =C2=A0}
>=20
> =C2=A0static void
> @@ -848,7 +846,6 @@ nfs4_ff_layout_stat_io_start_write(struct inode
> *inode,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 report =3D nfs4_ff_layoutstat_start_io(dss_in=
fo, &dss_info-
> >write_stat,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0requested, now);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_unlock(&dss_info->write_stat.lock);
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0set_bit(NFS4_FF_MIRROR_STAT_AVAIL, &mirror->f=
lags);
>=20
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (report)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 pnfs_report_layou=
tstat(inode, nfs_io_gfp_mask());
> @@ -872,7 +869,6 @@ nfs4_ff_layout_stat_io_end_write(struct rpc_task
> *task,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 requested, completed,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ktime_get(), task->tk_start);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 spin_unlock(&dss_info->write_stat.lock);
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0set_bit(NFS4_FF_MIRROR_STAT_AVAIL, &mirror->f=
lags);
> =C2=A0}
>=20
> =C2=A0static struct nfs4_ff_layout_ds *
> @@ -3139,6 +3135,7 @@ ff_layout_mirror_prepare_stats(struct
> pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layout_mirror *mirror;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layout_ds_stripe *dss_info;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layout_ds *mirror_ds;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0__u64 read_count, read_bytes, write_count, wr=
ite_bytes, ops;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 int i =3D 0, dss_id;
>=20
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 rcu_read_lock();
> @@ -3150,13 +3147,26 @@ ff_layout_mirror_prepare_stats(struct
> pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 mirror_ds =3D rcu_dereference(dss_info-
> >mirror_ds);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (IS_ERR_OR_NULL(mirror_ds))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0if
> (!test_and_clear_bit(NFS4_FF_MIRROR_STAT_AVAIL,
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0&mirror->flags) &&
> +
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_lock(&dss_info->read_stat.lock);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0read_count =3D dss_info-
> >read_stat.io_stat.ops_completed;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0read_bytes =3D dss_info-
> >read_stat.io_stat.bytes_completed;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_unlock(&dss_info->read_stat.lock);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_lock(&dss_info->write_stat.lock);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0write_count =3D dss_info-
> >write_stat.io_stat.ops_completed;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0write_bytes =3D dss_info-
> >write_stat.io_stat.bytes_completed;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_unlock(&dss_info->write_stat.lock);
> +
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0/* Skip a stripe with no completions since
> its last report */
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0ops =3D read_count + write_count;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0if (ops =3D=3D dss_info->last_reported_ops &&
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 type !=3D NFS4_FF_OP_LAYOUTRETURN)
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;
> +
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* mirror refcount put in cleanup_layoutstats
> */
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 if (!refcount_inc_not_zero(&mirror->ref))
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 continue;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0dss_info->last_reported_ops =3D ops;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 /* The pin holds a reference; it is exchanged
> out only
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0* under i_lock.=C2=A0 Put in
> ff_layout_free_layoutstats().
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0*/
> @@ -3166,18 +3176,10 @@ ff_layout_mirror_prepare_stats(struct
> pnfs_layout_hdr *lo,
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0NFS4_DEVICEID4_SIZE);
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 devinfo->offset =3D 0;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 devinfo->length =3D NFS4_MAX_UINT64;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_lock(&dss_info->read_stat.lock);
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->read_count =3D
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0dss_info-
> >read_stat.io_stat.ops_completed;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->read_bytes =3D
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0dss_info-
> >read_stat.io_stat.bytes_completed;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_unlock(&dss_info->read_stat.lock);
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_lock(&dss_info->write_stat.lock);
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->write_count =3D
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0dss_info-
> >write_stat.io_stat.ops_completed;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->write_bytes =3D
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0dss_info-
> >write_stat.io_stat.bytes_completed;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0spin_unlock(&dss_info->write_stat.lock);
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->read_count =3D read_count;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->read_bytes =3D read_bytes;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->write_count =3D write_count;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0devinfo->write_bytes =3D write_bytes;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 devinfo->layout_type =3D LAYOUT_FLEX_FILES;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 devinfo->ld_private.ops =3D &layoutstat_ops;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 priv->dss_info =3D dss_info;
> diff --git a/fs/nfs/flexfilelayout/flexfilelayout.h
> b/fs/nfs/flexfilelayout/flexfilelayout.h
> index f8280fa991bb8..69dfdcfb9664d 100644
> --- a/fs/nfs/flexfilelayout/flexfilelayout.h
> +++ b/fs/nfs/flexfilelayout/flexfilelayout.h
> @@ -95,6 +95,8 @@ struct nfs4_ff_layout_ds_stripe {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs_file_localio=C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0nfl;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 /* Published once by the first I/O; see
> nfs4_ff_layoutstat_set_start_time() */
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 atomic64_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 start_time;
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0/* Completed ops, both directions, as of this=
 stripe's last
> report */
> +=C2=A0 =C2=A0 =C2=A0 =C2=A0__u64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0last_reported_op=
s;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layoutstat=C2=A0 =C2=A0 =C2=A0=
 =C2=A0read_stat;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layoutstat=C2=A0 =C2=A0 =C2=A0=
 =C2=A0write_stat;
> =C2=A0};
> @@ -105,12 +107,9 @@ struct nfs4_ff_layout_mirror {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 u32=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0dss_count;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct nfs4_ff_layout_ds_stripe *dss;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 refcount_t=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ref;
> -=C2=A0 =C2=A0 =C2=A0 =C2=A0unsigned long=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0flags;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 u32=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0report_interv=
al;
> =C2=A0};
>=20
> -#define NFS4_FF_MIRROR_STAT_AVAIL=C2=A0 =C2=A0 =C2=A0 (0)
> -
> =C2=A0struct nfs4_ff_layout_segment {
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 struct pnfs_layout_segment=C2=A0 =C2=A0 =C2=
=A0 generic_hdr;
> =C2=A0 =C2=A0 =C2=A0 =C2=A0 u64=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0stripe_unit;
> --=20
> 2.52.0
>=20

--=20
Trond Myklebust
Linux NFS client maintainer, Hammerspace
trondmy@kernel.org, trond.myklebust@hammerspace.com
